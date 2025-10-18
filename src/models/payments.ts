import Model from "../helpers/model";
import Flutterwave from "../helpers/Flutterwave";
import request from 'request';

const flw = new Flutterwave();
class Payments extends Model {

    constructor() {
        super('payment_methods'); // Assuming 'payment_methods' is the table name
    }

    // wallet implementation
    //get balance
    async deletePaymentMethod(data: any) {
        const { payment_method_id, company_id, user_id } = data
        const paymentMethods = await this.selectDataQuery("payment_methods", `company_id = '${company_id}' AND payment_method_id = '${payment_method_id}'`);
        if (paymentMethods.length == 0) {
            return this.makeResponse(404, "payment method does not belong to your company");
        }
        await this.deleteData("payment_methods", `payment_method_id = '${payment_method_id}'`, user_id);
        return this.makeResponse(100, "payment method deleted");
    }

    async getWallet(wallet_id: string) {
        return await this.selectDataQuery("company_wallets", `wallet_id = '${wallet_id}'`);
    }


    async getCurrency(currency: string) {
        return await this.selectDataQuery("currencies", `currency = '${currency}'`);
    }

    async currencies() {
        return await this.selectDataQuery("currencies");
    }


    async requestWallet(data: any) {
        const { company_id, currency } = data;
        if ((await this.getCurrency(currency)).length == 0) {
            return this.makeResponse(404, "currency not supported");

        }
        const wallet_id = await this.createWallet(company_id, currency)
        return this.makeResponse(100, "success", wallet_id);
    }




    async companyWallets(company_id: string) {
        return await this.selectDataQuery("company_wallets", `company_id = '${company_id}'`);
    }

    async withdrawRequest(data: any) {
        try {
            const { user_id, company_id, amount, currency, payment_method_id } = data;
            const paymentMethods = await this.selectDataQuery("payment_methods", `payment_method_id = '${payment_method_id}'`);

            const wallet = await this.selectDataQuery("company_wallets", `company_id = '${company_id}' AND currency='${currency}'`);
            if (wallet.length == 0) {
                return this.makeResponse(404, "wallet not found");
            }

            const balance = wallet[0]['running_balance']
            const wCurrency = wallet[0]['currency']
            const wallet_id = wallet[0]['wallet_id']

            if (parseFloat(balance) < parseFloat(amount)) {
                return this.makeResponse(404, "Insufficient funds on the wallet");
            }

            if (paymentMethods.length == 0) {
                return this.makeResponse(404, "Payment method not found");
            }


            const recipient_account = paymentMethods[0]['account_number']
            const reference_id = this.getRandomString();
            const newTransaction = {
                company_id,
                payment_link: "",
                amount,
                user_id,
                currency,
                usd_amount: "",
                trans_type: "WITHDRAW",
                status: 'pending',
                description: "withdrawal",
                reference_id: reference_id
            };

            const insertedTransaction = await this.insertData('transactions', newTransaction);
            return this.makeResponse(100, "Pending transaction created successfully", newTransaction);
        } catch (error) {
            console.error("Error in addPaymentMethod:", error);
            return this.makeResponse(203, "Error adding payment method");
        }
    }
    async addPaymentMethod(data: any) {
        try {
            const { company_id, currency, user_id, method_type, provider_name, account_number, card_number, card_expiry_date, card_cvv, is_active } = data;
            const payment_method_id = this.getRandomString();

            const newPaymentMethod = {
                payment_method_id,
                currency,
                company_id,
                method_type,
                provider_name,
                account_number,
                card_number,
                card_expiry_date,
                card_cvv,
                created_by: user_id,
                is_active
            };

            const insertedPaymentMethod = await this.insertData('payment_methods', newPaymentMethod);
            return this.makeResponse(100, "Payment method added successfully", insertedPaymentMethod);
        } catch (error) {
            console.error("Error in addPaymentMethod:", error);
            return this.makeResponse(203, "Error adding payment method");
        }
    }

    async getPaymentMethods(data: any) {
        const company_id = data.company_id
        try {
            const paymentMethods = await this.selectDataQuery("payment_methods", `company_id = '${company_id}'`);
            if (paymentMethods.length > 0) {
                return this.makeResponse(100, "Payment methods fetched successfully", paymentMethods);
            } else {
                return this.makeResponse(404, "Payment methods not found");
            }
        } catch (error) {
            console.error("Error in getPaymentMethods:", error);
            return this.makeResponse(203, "Error fetching payment methods");
        }
    }

    async getTransactions(data: any) {
        const company_id = data.company_id
        const transactions: any = await this.callQuery(`select * from transactions t INNER JOIN company c on t.company_id = c.company_id where t.company_id = '${company_id}'`);
        return this.makeResponse(100, "success", transactions);
    }




    async getPaymentTypes() {
        try {
            const paymentTypes = ['mobile_money', 'bank_card']; // Example of static payment types
            return this.makeResponse(100, "Payment types fetched successfully", paymentTypes);
        } catch (error) {
            console.error("Error in getPaymentTypes:", error);
            return this.makeResponse(203, "Error fetching payment types");
        }
    }

    async getTransaction(txId: string) {
        return await this.selectDataQuery("transactions", `reference_id = '${txId}'`);
    }

    async webhook(body: any) {
        try {
            console.log("Received Payment:", body);
            const data = body.data;
            const status = data.status;

            // Check if the transaction status is successful
            if (status !== "successful") {
                // Handle cases where status is not successful
                return this.makeResponse(400, "Transaction status is not successful.");
            }

            const { currency, amount, tx_ref } = data;
            const getPendingTx = await this.getTransaction(tx_ref);

            // Check if the transaction exists and is pending
            if (getPendingTx.length === 0) {
                console.error("Transaction not found:", tx_ref);
                return this.makeResponse(404, "Transaction not found.");
            }
            if (getPendingTx[0].status !== 'pending') {
                console.error("Transaction not pending:", tx_ref);
                return this.makeResponse(409, "Transaction not in pending state.");
            }

            const request_id = tx_ref;




            // Process verification requests
            const requests = await this.selectDataQuery("verification_requests", `request_id = '${request_id}'`);
            if (requests.length === 0) {
                console.error("No document received for request:", request_id);
                return this.makeResponse(404, "No document received.");
            }

            // Update document status for each request
            requests.forEach(async (element: any) => {
                const doc_id = element.doc_id;
                const company_id = element.company_id;

                const documentUpdateOptions = {
                    doc_status: 'PendingVerification'
                };
                try {

                    if (doc_id == "KYB") {
                        const kybUpdate: any = {
                            kyb_status: 'pendingVerification',
                        };
                        await this.updateData('company', `company_id = '${company_id}'`, kybUpdate);
                    }

                    //await this.updateData('documents', `doc_id='${doc_id}'`, documentUpdateOptions);
                } catch (error) {
                    console.error("Error updating document status:", error);
                    // Handle potential errors in document update
                }
            });

            // Update verification request and transaction status
            const verificationRequestUpdateOptions = { payment_status: 'paid', status: 'pendingVerification' };
            await this.updateData('verification_requests', `request_id='${request_id}'`, verificationRequestUpdateOptions);

            const transactionUpdateOptions = { status: 'completed' };
            await this.updateData('transactions', `reference_id='${request_id}'`, transactionUpdateOptions);

            const UNIFIF_WALLET = "100000000"
            this.updateWalletBalance("", UNIFIF_WALLET, amount, 'deposit')

            return this.makeResponse(200, "Payment received and processed successfully.");
        } catch (error) {
            console.error("Error processing webhook:", error);
            return this.makeResponse(500, "Internal server error.");
        }
    }


    async requestPayment(body: any) {
        const reqAmount = body.amount;
        const company_id = body.company_id;
        const email = "info@muda.exchange";
        const phone = "";
        const name = "Muda tech";
        const currencyName = "USD"
        const transactionId: any = await this.createPendingTransaction(company_id, company_id, "payment_method_id", "", "amount", "currency", "description", "request_id");
        const rsp: any = await flw.InitiateTransactionRequest(transactionId, reqAmount, email, phone, name, currencyName);
        const rspData = JSON.parse(rsp);
        let respMessage = rspData['status'];

        if (respMessage == "success") {
            const hosted_link = rspData['data']['link'];
            respMessage = hosted_link;
        }
        return respMessage;
    }




    private initWebHook = async (data: any) => {

        const id = data.id

        var options = {
            'method': 'GET',
            'url': 'https://api.flutterwave.com/v3/transactions/' + id + '/verify',
            'headers': {
                'Content-Type': 'application/json',
                'Authorization': 'Bearer ' + process.env.FLW_PV_KEY
            }
        };
        console.log(options)
        request(options, async function (error: any, rsp: any) {
            if (error) throw new Error(error);
            console.log(rsp.body);
            //parse the json
            const rData = JSON.parse(rsp.body)
            const rspData = rData['data']
            const currency = rspData.currency
            console.log(currency)

            const amount = rspData.amount
            const status = rspData.status
            const tx_ref = rspData.tx_ref
            const flw_ref = rspData.flw_ref

            //check currency
            if (status == "successful") {

            } else {

            }


        });


    }




}

export default Payments;

