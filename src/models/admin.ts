import Model from "../helpers/model";
import jwt from 'jsonwebtoken';

class Admin extends Model {

    constructor() {
        super('users'); // Assuming 'users' is the table name
    }

    //stats

    async getStats(data: any) {
        try {
            let documentLogs = await this.callRawQuery(`SELECT count(*) as count FROM users  `);
            return this.makeResponse(100, "Success", documentLogs);
        } catch (error) {
            console.error("Error in getAllDocumentShareLogs:", error);
            return this.makeResponse(203, "Error fetching document share logs");
        }
    }
    async shareHistory(data: any) {
        try {
            const user_id = data.user_id;


            const q = `(SELECT * FROM document_share_log  ORDER BY created_on desc)`;
            //const q = `(SELECT * FROM document_share_log WHERE  receiver_email = '${userEmail}' OR  receiver_id='${company_id}' ORDER BY created_on desc)`;
            let documentLogs = await this.callRawQuery(q);




            // Process each document to fetch additional details and determine op_type
            for (let i = 0; i < documentLogs.length; i++) {
                const doc = documentLogs[i];
                const request_id = doc.request_id;
                const op_type = doc.op_type;
                let document = []
                if (op_type == "request") {
                    document = await this.requestLog(request_id);
                } else {
                    document = await this.ShareLog(request_id);
                }
                doc['documents'] = document;
            }

            return this.makeResponse(100, "Success", documentLogs);
        } catch (error) {
            console.error("Error in getAllDocumentShareLogs:", error);
            return this.makeResponse(203, "Error fetching document share logs");
        }
    }


    async getSystemUserById(userId: string) {
        console.log("userId", userId)
        return await this.callRawQuery(`SELECT * FROM system_users where user_id ='${userId}' `);
    }
    async getSystemUserByEmail(userId: string) {
        return await this.callRawQuery(`SELECT * FROM system_users where email ='${userId}' `);
    }
    async SystemUsers() {
        return await this.callRawQuery(`SELECT * FROM system_users`);
    }

    async login(data: any) {
        const { email, password } = data;
        const hashedPassword = this.hashPassword(password);
        console.log(hashedPassword)

        try {
            // Fetch user by 
            const users = await this.selectDataQuery("system_users", `email = '${email}' AND password='${hashedPassword}'`);
            const user = users.length > 0 ? users[0] : null;

            if (!user) {
                return this.makeResponse(203, "User not found");
            }
            let user_id = user.user_id
            let staff_id = ""
            let company_id = "MUDA"
            const jwts: any = process.env.JWT_SECRET
            const token = jwt.sign({ id: staff_id, user_id, company_id }, jwts, {
                expiresIn: 86400 // 24 hours
            });

            const response = { ...user, company: [], jwt: token };
            return this.makeResponse(100, "Login successful", response);
        } catch (error) {
            console.error("Error in login:", error);
            return this.makeResponse(203, "Error logging in");
        }
    }
    async updateUser(data: any) {
        try {
            const { first_name, user_id, last_name, phone_number, password } = data;
            const updates: any = {};


            const existingUser = await this.getSystemUserById(user_id);
            if (existingUser.length == 0) {
                return this.makeResponse(404, "User Id not found");
            }

            if (first_name) updates.first_name = first_name;
            if (last_name) updates.last_name = last_name;
            if (phone_number) updates.phone_number = phone_number;
            if (password) updates.password = this.hashPassword(password);

            await this.updateData('system_users', `user_id = '${user_id}'`, updates);
            return this.makeResponse(100, "User updated successfully");
        } catch (error) {
            console.error("Error in updateUser:", error);
            return this.makeResponse(203, "Error updating user");
        }
    }
    async resetPassword(data: any) {
        const { user_id, email } = data;
        const newPassword = this.getRandomString();

        const hashedNewPassword = this.hashPassword(newPassword);

        const existingUser = await this.getSystemUserByEmail(email);
        if (existingUser.length == 0) {
            return this.makeResponse(404, "User Id not found" + user_id);
        }
        const first_name = existingUser[0].first_name
        const updates: any = {
            password: hashedNewPassword
        };
        await this.updateData('system_users', `user_id = '${user_id}'`, updates);
        this.sendEmail("ADMIN_PASSWORD_RESET", email, first_name, newPassword);
        return this.makeResponse(100, "success");
    }
    async addUser(data: any) {
        const { email, first_name, last_name, phone_number } = data;

        if (!email || !first_name || !last_name) {
            return this.makeResponse(400, "Required fields are missing");
        }

        const password = this.getRandomString();



        const hashedPassword = this.hashPassword(password);
        const existingUser = await this.getSystemUserByEmail(email);
        if (existingUser.length > 0) {
            return this.makeResponse(404, "Email already exists");
        }

        if (password.length < 8) {
            return this.makeResponse(203, "Password should be atleast 8 characters");
        }
        if (phone_number.length < 6) {
            return this.makeResponse(203, "Invalid phone number");
        }

        const user_id = "A" + this.getRandomString();
        const otp = await this.getOTP(email, user_id);
        const newUser = {
            user_id,
            phone_number,
            email,
            first_name,
            last_name,
            status: 'active',
            password: hashedPassword
        };

        const insertedUser = await this.insertData('system_users', newUser);

        if (insertedUser !== false) {
            this.sendEmail("ADMIN_REGISTRATION", email, first_name, password);
            return this.makeResponse(100, "User added successfully", newUser);
        } else {
            return this.makeResponse(203, "Inserting data failed");
        }
    }

    async users(status: string) {
        return await this.callQuery(`select * from users where status = '${status}' order by id desc`);
    }
    async companydetails(id: string) {
        const companyData = await this.getCompanyData(id);
        const transactions = await this.selectDataQuery("transactions", `company_id='${id}'`);
        const verifications = await this.selectDataQuery("verification_requests", `company_id='${id}'`);
        const company_members = await this.selectDataQuery("company_members", `company_id='${id}'`);
        const documents: any = this.companyDocuments(id)

        const rspArray = {
            "companyInfo": companyData,
            "documents": documents,
            "transactions": transactions,
            "verifications": verifications,
            "company_members": company_members
        }
        return rspArray
    }



    async VerificationRequests() {
        return await this.callQuery(`select * from verification_requests order by id desc limit 100`);
    }

    async Transactions() {
        return await this.callQuery(`select * from transactions order by transaction_id desc limit 100 `);
    }

    async CompanyWallets() {
        return await this.callQuery(`select * from company_wallets`);
    }

    async companies() {
        return await this.callQuery(`select * from company order by created_at desc`);
    }

    async fees() {
        return await this.callQuery(`select * from doc_prices p INNER JOIN document_type t ON p.doc_id = t.doc_code inner join countries c on c.id = p.country_id`);
    }
    async getDocFees(docId: string, country_id: string) {
        return await this.selectDataQuery(`doc_prices`, `doc_id='${docId}' AND country_id='${country_id}'`);
    }
    async getCustomeFields(doc_id: any) {
        try {
            return await this.selectDataQuery('custome_fields', `doc_id='${doc_id}'`);
        } catch (error) {
            return this.makeResponse(500, "Internal server error");
        }
    }

    async createDocumentType(data: any) {
        try {
            const { doc_type, is_default, currency } = data;
            const newDocumentType = {
                doc_type,
                is_default,
                currency
            };
            const insertedDocumentType = await this.insertData('document_type', newDocumentType);
            if (insertedDocumentType == false) {
                return this.makeResponse(203, "Error creating document type");
            }
            return this.makeResponse(200, "Document type created successfully");
        } catch (error) {
            return this.makeResponse(500, "Internal server error");
        }
    }
    async approveVerifier(data: any) {
        try {
            const { status, user_id, reason, company_id } = data;
            const updates: any = {};


            const existingUser = await this.getUserById(user_id);
            if (existingUser.length == 0) {
                // return this.makeResponse(404, "User Id not found");
            }
            //const first_name = existingUser[0].first_name

            if (status !== "approved" && status != "rejected") {
                return this.makeResponse(404, "status is either approved or rejected");

            }
            if (status) updates.status = status;
            if (reason) updates.reason = reason;
            if (user_id) updates.approved_by = user_id;

            const updatesC: any = {
                is_verifier: 'yes',
                verifier_status: status
            };


            await this.updateData('verifiers', `company_id = '${company_id}'`, updates);
            await this.updateData('company', `company_id = '${company_id}'`, updatesC);

            if (status == 'approved') {
                this.createWallet(company_id);
            }

            return this.makeResponse(100, "Verifier account approved successfully");
        } catch (error) {
            console.error("Error in updateUser:", error);
            return this.makeResponse(203, "Error updating user");
        }
    }

    async editDocumentType(data: any) {
        try {
            const { doc_code, doc_type, is_default } = data;
            const updatedDocumentType = {
                doc_type,
                is_default
            };
            const updated = await this.updateData('document_type', `doc_code='${doc_code}'`, updatedDocumentType);
            if (!updated) {
                return this.makeResponse(203, "Error updating document type");
            }
            return this.makeResponse(200, "Document type updated successfully");
        } catch (error) {
            return this.makeResponse(500, "Internal server error");
        }
    }

    async deleteDocumentType(data: any) {
        return this.makeResponse(500, "Deleting a document type not allowed at the moment");

    }









    async createFee(data: any) {
        try {
            const { doc_id, country_id, verification_price, currency } = data;

            // Check if required fields are present and not empty
            if (!doc_id || !country_id || !verification_price || !currency) {
                return this.makeResponse(400, "Missing required fields");
            }

            const fees = await this.getDocFees(doc_id, country_id)
            if (fees.length > 0) {
                return this.makeResponse(203, "Fees for document already set");
            }

            const docInfo = await this.getDocumentType(doc_id);
            if (docInfo.length == 0) {
                return this.makeResponse(404, "Document not found");
            }

            const newFee = {
                doc_id,
                country_id,
                verification_price,
                currency
            };

            const insertedFee = await this.insertData('doc_prices', newFee);
            if (insertedFee == false) {
                return this.makeResponse(203, "Error adding fee");
            }

            return this.makeResponse(200, "Fee added successfully");
        } catch (error) {
            return this.makeResponse(500, "Internal server error");
        }
    }

    async deleteFee(data: any) {
        const { price_id, userId } = data
        console.log("feeDelete==>", data)
        try {
            await this.deleteData('doc_prices', `price_id = '${price_id}'`);
            return this.makeResponse(100, "item deleted successfully");
        } catch (error) {
            console.error("Error in deleteUser:", error);
            return this.makeResponse(203, "Error deleting item");
        }
    }

    async editFee(data: any) {
        try {
            const { doc_id, country_id, price_id, verification_price, currency } = data;

            // Check if required fields are present and not empty
            if (!doc_id || !price_id || !verification_price || !currency) {
                return this.makeResponse(400, "Missing required fields");
            }

            const fees = await this.getDocFees(doc_id, country_id)
            if (fees.length > 0) {
                return this.makeResponse(203, "Fees for document already set");
            }

            const docInfo = await this.getDocumentType(doc_id);
            if (docInfo.length == 0) {
                return this.makeResponse(404, "Document not found");
            }

            const newFee = {
                doc_id,
                country_id,
                verification_price,
                currency
            };

            const insertedFee = await this.updateData('doc_prices', `price_id='${price_id}'`, newFee);
            if (insertedFee == false) {
                return this.makeResponse(203, "Error adding fee");
            }

            return this.makeResponse(200, "Fee added successfully");
        } catch (error) {
            return this.makeResponse(500, "Internal server error");
        }
    }

    async addCustomeFields(data: any) {
        try {
            const { input_type, doc_id, postField, sub_documents, label } = data;
            return this.makeResponse(400, "adding field Items has been disabled");

            // Check if required fields are present and not empty
            if (!input_type || !doc_id || !postField || !label) {
                return this.makeResponse(400, "Missing required fields");
            }

            const docInfo = await this.getDocumentType(doc_id);
            if (docInfo.length == 0) {
                return this.makeResponse(404, "Document not found");
            }

            const newCustomField = {
                input_type,
                doc_id,
                postField,
                sub_documents,
                label
            };

            const insertedCustomField = await this.insertData('custome_fields', newCustomField);
            if (insertedCustomField == false) {
                return this.makeResponse(203, "Error adding custom field");
            }

            return this.makeResponse(200, "Custom field added successfully");
        } catch (error) {
            return this.makeResponse(500, "Internal server error");
        }
    }

    async editCustomeFields(data: any) {
        try {
            const { id, input_type, doc_id, postField, sub_documents, label } = data;
            return this.makeResponse(400, "editing Item has been disabled");

            const docInfo = await this.getDocumentType(doc_id);
            if (docInfo.length == 0) {
                return this.makeResponse(404, "Document not found");
            }

            const updatedCustomField = {
                input_type,
                doc_id,
                postField,
                sub_documents,
                label
            };

            const updated = await this.updateData('custome_fields', `id='${id}'`, updatedCustomField);
            if (!updated) {
                return this.makeResponse(203, "Error updating custom field");
            }

            return this.makeResponse(200, "Custom field updated successfully");
        } catch (error) {
            return this.makeResponse(500, "Internal server error");
        }
    }



    async NotificationTempates() {
        const notifications = await this.callQuery(`select * from notification_templates`);
        return this.makeResponse(100, "success", notifications);
    }

    async updateNotification(req: any) {
        console.log("updateNotification", req)
        const id = req.id
        const updates: any = {
            title: req.title,
            body: req.body
        };
        await this.updateData('notification_templates', `id = '${id}'`, updates);
        return this.makeResponse(100, "Update success");
    }
    async GetStats() {
        const users: any = await this.callQuery(`SELECT COUNT(*) AS count FROM users`);
        const usersActive: any = await this.callQuery(`SELECT COUNT(*) AS count FROM users where status='active'`);
        const companiesInfo: any = await this.callQuery(`SELECT COUNT(*) AS count FROM company`);
        const documents: any = await this.callQuery(`SELECT COUNT(*) AS count FROM documents`);
        const companiesInfoVerified: any = await this.callQuery(`SELECT COUNT(*) AS count FROM documents WHERE doc_status='verified'`);
        const transactions: any = await this.callQuery(`SELECT COUNT(*) AS count FROM transactions`);
        const verifiers: any = await this.callQuery(`SELECT COUNT(*) AS count FROM verifiers`);
        const companyMembers: any = await this.callQuery(`SELECT COUNT(*) AS count FROM company_members`);
        const systemUsers: any = await this.callQuery(`SELECT COUNT(*) AS count FROM system_users`);

        return {
            companies: companiesInfo.length ? companiesInfo[0].count : 0,
            documents: documents.length ? documents[0].count : 0,
            verified: companiesInfoVerified.length ? companiesInfoVerified[0].count : 0,
            transactions: transactions.length ? transactions[0].count : 0,
            verifiers: verifiers.length ? verifiers[0].count : 0,
            companyMembers: users.length ? users[0].count : 0,
            systemUsers: systemUsers.length ? systemUsers[0].count : 0,
            users: users.length ? users[0].count : 0,
            usersActive: usersActive.length ? usersActive[0].count : 0
            
        };
    }

    async notificationsQualifiers() {
        return await this.callQuery(`select * from notification_qualifiers`);

    }




}

export default Admin;
