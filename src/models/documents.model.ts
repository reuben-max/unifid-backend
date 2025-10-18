import Model from "../helpers/model";

class Documents extends Model {

    constructor() {
        super('documents');
    }

    async createDocument(data: any) {
        try {
            let { user_id, doc_id, company_id, docType, extention, custome_fields, document, issues, is_valid_for_kyc, filename } = data;

            console.log("createDocument data", data);

            const folder_id = data.folder_id || company_id

            if (docType == "PROFILE_PIC") {
                console.log("PROFILE_PIC", { logo: document })
                console.log("PROFILE_PIC", company_id)
                await this.updateData('company', `company_id = '${company_id}'`, { logo: document });
                return this.makeResponse(100, "Profile picture added");
            }

            if (docType == "SOCIAL") {
                console.log("PROFILE_PIC", company_id)
                const social = { fb: '' }
                await this.updateData('company', `company_id = '${company_id}'`, social);
                return this.makeResponse(100, "social link updated");
            }



            if (!docType || !company_id || !document) {
                return this.makeResponse(400, "Required fields are missing");
            }

            const cinfo = await this.getCompanyById(company_id);
            if (cinfo.status !== 100) {
                // return this.makeResponse(404, "Company id not found");
            }


            //  const docExists =  await this.selectDataQuery('documents', `doc_type = '${docType}' AND owner_id = '${company_id}'  ` );

            //  if(docExists.length>0){
            // return this.makeResponse(400, "document type already exists");
            // }


            if (!this.isValidJson(custome_fields) && custome_fields.length > 0) {
                return this.makeResponse(400, "Custom fields data is not valid JSON");
            }

            // Begin transaction
            await this.beginTransaction();

            // Create columns and insert custom fields data
            const tableName = 'documents_custome_data';


            const datap = JSON.parse(custome_fields);
            let newCustomFieldData: any = { doc_id }; // Initialize the object with doc_id

            for (const obj of datap) {
                for (const [key, value] of Object.entries(obj)) {
                    console.log(`Key: ${key}, Value: ${value}`);
                    await this.checkAndAddColumn(tableName, key);
                    newCustomFieldData[key] = value; // Add key-value pair to the object
                }
            }

            console.log("newCustomFieldData", newCustomFieldData);


            company_id = data.owner_id || company_id

            // Insert document data
            const newDocument = {
                doc_id,
                folder_id,
                doc_type: docType,
                owner_id: company_id,
                uploaded_by: user_id,
                extention,
                custome_fields: JSON.stringify([]),//JSON.stringify(custome_fields),
                doc_url: document,
                issues: issues || [],
                is_kyc: is_valid_for_kyc || false,
                filename: filename,
            };
            const doc = await this.insertData('documents', newDocument);
            if (doc == false) {
                await this.rollbackTransaction();
                return this.makeResponse(203, "Saving document failed");
            }
            await this.insertData(tableName, newCustomFieldData);
            // Commit transaction
            await this.commitTransaction();

            return this.makeResponse(100, "Document created successfully", newDocument);
        } catch (error) {
            console.error("Error in createDocument:", error);
            // Rollback transaction if an error occurs
            await this.rollbackTransaction();
            return this.makeResponse(203, "Error creating document");
        }
    }


    async updateDocument(docId: any, data: any) {
        try {
            const { doc_type, owner_id, status, doc_url } = data;
            const updates = [];

            // Validate required fields
            if (!doc_type && !owner_id) {
                return this.makeResponse(400, "No fields to update");
            }

            if (doc_type) updates.push(`doc_type = '${doc_type}'`);
            if (owner_id) updates.push(`owner_id = ${owner_id}`);

            const updateString = updates.join(', ');

            await this.updateData('documents', `doc_id = ${docId}`, updateString);
            return this.makeResponse(100, "Document updated successfully");
        } catch (error) {
            console.error("Error in updateDocument:", error);
            return this.makeResponse(203, "Error updating document");
        }
    }

    isValidJson(str: string): boolean {
        try {
            JSON.parse(str);
            return true;
        } catch (error) {
            return false;
        }
    }

    async deleteDocument(companyId: string, docId: any) {
        try {
            console.log("docId", docId)
            console.log("companyId", companyId)
            //  await this.updateData('documents', `doc_id = '${docId}'`, { deleted: true });
            const doc = await this.selectDataQuery("documents", `doc_id = '${docId}'`);

            const docstatus = doc[0]['doc_status'];
            if (docstatus != 'unverified') {
                return this.makeResponse(203, `Document status '${docstatus}' can't be deleted`);
            }
            await this.deleteData('documents', `doc_id = '${docId}'`, companyId);
            await this.deleteData('documents_custome_data', `doc_id = '${docId}'`, companyId);
            return this.makeResponse(100, "Document deleted successfully");
        } catch (error) {
            console.error("Error in deleteDocument:", error);
            return this.makeResponse(203, "Error deleting document");
        }
    }

    async getDocumentById(docId: any) {
        try {
            const documents = await this.selectDataQuery("documents", `doc_id = '${docId}'`);
            if (documents.length > 0) {
                return this.makeResponse(100, "Document fetched successfully", documents[0]);
            } else {
                return this.makeResponse(404, "Document not found");
            }
        } catch (error) {
            console.error("Error in getDocumentById:", error);
            return this.makeResponse(203, "Error fetching document");
        }
    }



    async updateConnections() {
        const connection = await this.selectDataQuery("connections");
        for (let i = 0; i < connection.length; i++) {
            const companyId = connection[i]['company_a_id']
            const userCompany = connection[i]['company_b_id']
            const id = connection[i]['id']
            const connection_id = this.getConnectionId(companyId, userCompany);
            const newRequest = { connection_id };
            await this.updateData('connections', `id = '${id}'`, newRequest);

        }


    }

    async getuserDocuments(sent_company_id: string, data: any) {
        try {

            const userCompany = data.company_id //logged in compay Id
            // this.updateConnections()


            const companyId = sent_company_id
            const connection_id = this.getConnectionId(companyId, userCompany);

            let documents: any = []
            if (companyId != userCompany) {
                //get connection
                const connection = await this.selectDataQuery("connections", `connection_id = '${connection_id}' `);
                if (connection.length == 0) {
                    return this.makeResponse(100, "invalid access", []);
                }
                const connection_type = connection[0].connection_type
                if (connection_type == "managed") {
                    documents = await this.companyDocuments(companyId)
                } else {
                    documents = await this.CompanysharedDocuments(userCompany, companyId)
                }

            } else {
                documents = await this.companyDocuments(companyId)

            }


            const received: any = [];
            const sent: any = []

            const docArray = []

            for (let i = 0; i < documents.length; i++) {
                const doc_code = documents[i]['doc_code']
                const country = documents[i]['country_code']
                const doc_id = documents[i]['doc_id']

                const price = await this.GetVerificationPrice(doc_code, country);
                documents[i]['verification_price'] = price
                documents[i]['custome_fields'] = await this.GetCustomeFields(doc_id)
                docArray.push(documents[i])
            }

            const rsp = {
                my_documents: docArray,
                received: received,
                sent: sent
            }
            return this.makeResponse(100, "Documents fetched successfully", rsp);
        } catch (error) {
            console.error("Error in getAllDocuments:", error);
            return this.makeResponse(203, "Error fetching documents");
        }
    }



    async createVerificationRequest(data: any) {
        try {
            const { company_id, payment_method_id, user_id, documents } = data;
            if (!company_id || !documents || documents.length === 0) {
                return this.makeResponse(400, "Required fields are missing or no documents attached");
            }

            const cProfile = await this.getCompanyProfile(company_id);
            if (!cProfile || cProfile.length === 0) {
                return this.makeResponse(400, "Company profile not found");
            }
            const { country_code, contact_email: email, currency_code: currency } = cProfile[0];

            const request_id = this.getRandomString();
            let sent = 0;
            let debitSum: any = 0;

            let reason = 'No document sent'
            for (const doc_id of documents) {
                const unverifiedDocuments = await this.selectDataQuery("documents", `doc_id = '${doc_id}' AND doc_status != 'verified'`);
                if (unverifiedDocuments.length > 0) {
                    const { doc_type: doc_code } = unverifiedDocuments[0];
                    let status = 'PendingPayment';

                    const vPrice = await this.GetVerificationPrice(doc_code, country_code);
                    const verifiers: any = await this.getDocVerifiers(doc_code);

                    if (verifiers.length === 0) {
                        reason = 'no verifiers';
                    } else {
                        debitSum += vPrice;
                        const newRequest = { request_id, company_id, doc_id, reject_reason: reason };
                        const insertedRequest = await this.insertData('verification_requests', newRequest);
                        if (insertedRequest !== false) {
                            sent += 1;
                        }
                    }
                }
            }

            if (sent > 0) {
                let paymentInfo: any = "";
                if (debitSum > 0) {
                    const conAmount: any = await this.convertUsdToCurrency(debitSum, currency);
                    const formattedConAmount = parseFloat(conAmount).toFixed(2); // Ensure amount is formatted to 2 decimal places
                    const formattedDebitSum = parseFloat(debitSum).toFixed(2); // Apply formatting for consistency
                    const paymentItems = { amount: formattedConAmount, currency, request_id };
                    const tx_hash = await this.createPendingTransaction(company_id, user_id, payment_method_id, formattedDebitSum, formattedConAmount, currency, "payment for verification", request_id);
                    this.sendEmail("DOCUMENTS_VERIFICATION", email);
                    paymentInfo = tx_hash.data
                }
                return this.makeResponse(100, `${sent} documents sent for verification`, paymentInfo);
            } else {
                return this.makeResponse(203, reason);
            }
        } catch (error) {
            console.error("Error in createVerificationRequest:", error);
            return this.makeResponse(203, "Error creating request");
        }
    }




    async approveDocument(data: any) {
        try {
            const { company_id, user_id, status, reason, request_id, doc_id } = data;
            const allowedStatus = ['verified', 'rejected']

            if (!allowedStatus.includes(status)) {
                return this.makeResponse(203, "Allowed status is either verified or rejected ");
            }

            if (status == "rejected" && reason == "") {
                return this.makeResponse(203, "reason for rejection is required");
            }

            if (!company_id || !doc_id) {
                return this.makeResponse(400, "Required fields are missing");
            }

            const requestinfo = await this.selectDataQuery("verification_requests", `request_id = '${request_id}' AND doc_id='${doc_id}' AND status='pending' `);
            if (requestinfo.length == 0) {
                return this.makeResponse(400, "Request not found");
            }

            const newRequest = {
                status,
                reject_reason: reason,
                approved_by: user_id
            };
            const newRequest2 = {
                doc_status: status,
                approved_by: user_id
            };


            await this.updateData('verification_requests', `request_id = '${request_id}' and doc_id='${doc_id}'`, newRequest);

            //if (status == "verified") {
            await this.updateData('documents', `doc_id='${doc_id}'`, newRequest2);
            //}
            const cProfile = await this.getCompanyProfile(company_id)
            const email = cProfile[0]['email']

            this.sendEmail("DOCUMENT_VERIFIED", email);
            return this.makeResponse(100, "Request successful");
        } catch (error) {
            console.error("Error in createRequest:", error);
            return this.makeResponse(203, "Error creating request");
        }
    }

    async updateRequest(requestId: any, data: any) {
        try {
            const { requested_by, receiver, requested_documents, status } = data;
            const updates = [];

            // Validate required fields
            if (!requested_by && !receiver && !requested_documents && !status) {
                return this.makeResponse(400, "No fields to update");
            }

            if (requested_by) updates.push(`requested_by = '${requested_by}'`);
            if (receiver) updates.push(`receiver = '${receiver}'`);
            if (requested_documents) updates.push(`requested_documents = '${requested_documents}'`);
            if (status) updates.push(`status = '${status}'`);

            const updateString = updates.join(', ');

            await this.updateData('requests', `request_id = '${requestId}'`, updateString);
            return this.makeResponse(100, "Request updated successfully");
        } catch (error) {
            console.error("Error in updateRequest:", error);
            return this.makeResponse(203, "Error updating request");
        }
    }

    async deleteRequest(requestId: any) {
        try {
            await this.updateData('requests', `request_id = '${requestId}'`, { deleted: true });
            return this.makeResponse(100, "Request deleted successfully");
        } catch (error) {
            console.error("Error in deleteRequest:", error);
            return this.makeResponse(203, "Error deleting request");
        }
    }

    async getRequestByIdoLD(requestId: any) {
        try {
            const requests = await this.selectDataQuery("verification_requests", `request_id = '${requestId}'`);
            if (requests.length > 0) {
                return this.makeResponse(100, "Request fetched successfully", requests[0]);
            } else {
                return this.makeResponse(404, "Request not found");
            }
        } catch (error) {
            console.error("Error in getRequestById:", error);
            return this.makeResponse(203, "Error fetching request");
        }
    }

    async getAllRequests(companyId: string) {
        try {
            const requests = await this.verificationRequests(companyId);
            return this.makeResponse(100, "Requests fetched successfully", requests);
        } catch (error) {
            console.error("Error in getAllRequests:", error);
            return this.makeResponse(203, "Error fetching requests");
        }
    }

    async getDocumentsToVerify(companyId: string) {
        try {
            // First, retrieve the doc_ids from the verifiers table
            const verifiers: any = await this.callQuery(`SELECT doc_id FROM verifiers WHERE company_id = '${companyId}' `);
            const docIds = verifiers.map((row: any) => row.doc_id);
            const requests = await this.callRawQuery(`SELECT v.doc_id,v.status,v.created_on, v.request_id,c.company_id,company_name, COUNT(*) AS number_of_documents
                FROM verification_requests v
                INNER JOIN documents d ON v.doc_id = d.doc_id
                INNER JOIN company c ON d.owner_id = c.company_id
                INNER JOIN document_type t ON d.doc_type = t.doc_code
                WHERE  d.doc_type IN (${docIds.join(',')}) AND v.status='pendingVerification'
                GROUP BY v.request_id`);

            let p = []

            for (let i = 0; i < requests.length; i++) {
                const doc = requests[i];
                const doc_id = doc.doc_id;
                doc['documents'] = await this.getDocument(doc_id)
                doc['op_type'] = doc.sender_id = "sent";
                p.push(doc)
            }

            return this.makeResponse(100, "success", p);
        } catch (error) {
            console.error("Error in getAllRequests:", error);
            return this.makeResponse(203, "Error fetching requests", []);
        }
    }


    async getRequestById(request_id: string) {
        try {
            const requests = await this.SingleRequest(request_id);

            return this.makeResponse(100, "Requests fetched successfully", requests);
        } catch (error) {
            console.error("error:", error);
            return this.makeResponse(203, "Error fetching requests");
        }
    }

    async getSubDocuments(docs: any) {
        const docResponse = await this.callRawQuery(`select * from document_type WHERE doc_code IN (${docs})`)
        return docResponse;
    }

    async getDocumentCustomFields(doc_id: string) {
        try {
            let requests: any = await this.callRawQuery(`select * from custome_fields where doc_id = '${doc_id}' order by rank_id`);
            for (let i = 0; i < requests.length; i++) {
                const input_type = requests[i]['input_type']
                if (input_type == "select") {
                    const sub_documents = requests[i]['sub_documents']
                    requests[i]['sub_documents'] = await this.getSubDocuments(sub_documents)
                }
            }

            return this.makeResponse(100, "success", requests);
        } catch (error) {
            console.error("Error in getAllRequests:", error);
            return this.makeResponse(203, "Error fetching requests");
        }
    }










    async requestDocuments(data: any) {
        try {
            const { email, documents, message, company_id, user_id } = data;

            if (!email || !documents) {
                return this.makeResponse(400, "Required fields are missing");
            }

            let receiver_id = ""
            let sender_name = ""

            const companyInfo = await this.getCompanyData(company_id);
            if (companyInfo.length == 0) {
                return this.makeResponse(400, "company id not valid");
            }
            const companyName = companyInfo[0]['company_name']


            if (receiver_id == company_id) {
                return this.makeResponse(400, "You are sending documents to your own company ");
            }

            const existingUser = await this.getUserByEmail(email);
            if (existingUser.length > 0) {
                receiver_id = existingUser[0].company_id
                sender_name = existingUser[0].first_name
            }
            const request_id = this.getRandomString()

            const newShareLog = {
                request_id,
                sender_id: company_id,
                receiver_email: email,
                receiver_id: receiver_id,
                created_by: user_id,
                op_type: "request",
                status: "pending"
            };
            const insertedShareLog = await this.insertData('document_share_log', newShareLog);
            if (insertedShareLog == false) {
                return this.makeResponse(203, "Error adding documents");
            }

            let sent = 0;
            let reqDocs = []

            for (let i = 0; i < documents.length; i++) {
                const doc_id = documents[i]
                const documentInfo = await this.getDocumentType(doc_id)
                if (documentInfo.length > 0) {
                    const documentName = documentInfo[0]['doc_type']

                    const newShareLog = {
                        request_id,
                        doc_id: doc_id,
                        doc_type_id: doc_id,
                        status: "pending"
                    };
                    const insertedShareLog = await this.insertData('document_share_log_docs', newShareLog);
                    if (insertedShareLog !== false) {
                        reqDocs.push(documentName)
                        sent++;
                    }
                }
            }

            if (sent > 0) {
                this.sendEmail("DOCUMENT_REQUEST", email, companyName, request_id, reqDocs, message)
                return this.makeResponse(100, `${sent} Documents have requested sent`);
            } else {
                return this.makeResponse(203, "Documents to share not found on the system");
            }


        } catch (error) {
            console.error("Error in createDocumentShareLog:", error);
            return this.makeResponse(203, "Error creating document share log");
        }
    }


    async sendDocuments(data: any) {
        try {
            const { email, pack_id, documents, message, company_id, user_id } = data;

            if (!email || !documents) {
                return this.makeResponse(400, "Required fields are missing");
            }
            const companyInfo = await this.getCompanyData(company_id);
            if (companyInfo.length == 0) {
                return this.makeResponse(400, "company id not valid");
            }
            const companyName = companyInfo[0]['company_name']
            let receiver_id = ""

            const existingUser = await this.getUserByEmail(email);
            if (existingUser.length > 0) {
                receiver_id = existingUser[0].company_id
            }

            if (receiver_id == company_id) {
                return this.makeResponse(400, "You are sending documents to your own company ");
            }

            if(documents.length==0){
                return this.makeResponse(400, "No documents attached");

            }
            const request_id = this.getRandomString()

            const newShareLog = {
                request_id,
                sender_id: company_id,
                receiver_email: email,
                receiver_id: receiver_id,
                created_by: user_id,
                op_type: "send",
                status: "pending"
            };
            const insertedShareLog = await this.insertData('document_share_log', newShareLog);
            if (insertedShareLog) {
                return this.makeResponse(203, "Error adding documents");
            }

            let sent = 0;
            let reqDocs = []

            for (let i = 0; i < documents.length; i++) {
                const doc_id = documents[i]
                const documentInfo = await this.validateDocumentAccess(doc_id, company_id)
                if (documentInfo.length > 0) {
                    const documentName = documentInfo[0]['doc_type']
                    const doc_code = documentInfo[0]['doc_code']

                    const newShareLog = {
                        request_id,
                        doc_id: doc_id,
                        doc_type_id: doc_code,
                        status: "pending"
                    };
                    const insertedShareLog = await this.insertData('document_share_log_docs', newShareLog);
                    if (insertedShareLog !== false) {
                        reqDocs.push(documentName)
                        sent++;
                    }
                }
            }

            if (sent > 0) {
                this.sendEmail("DOCUMENT_SENT", email, companyName, request_id, reqDocs, "", message)
                return this.makeResponse(100, `${sent} Documents have been sent`);
            } else {
                return this.makeResponse(203, "U don't have permission to share this documents");
            }


        } catch (error) {
            console.error("Error in createDocumentShareLog:", error);
            return this.makeResponse(203, "Error creating document share log");
        }
    }


    async AcceptDocument(data: any) {
        try {
            const { doc_id, status, reason, company_id, user_id, request_id } = data;
            let share_doc_id = doc_id

            if (!status || !doc_id) {
                return this.makeResponse(400, "Required fields are missing");
            }

            const allowedStatus = ['approved', 'rejected']

            if (!allowedStatus.includes(status)) {
                return this.makeResponse(203, "Allowed status is either accepted or rejected ");
            }

            if (status == "rejected" && reason == "") {
                return this.makeResponse(203, "reason for rejection is required");
            }

            const eq = await this.selectDataQuery("document_share_log", `request_id='${request_id}'`)
            if (eq.length == 0) {
                return this.makeResponse(404, "request not found");
            }
            const op_type = eq[0]['op_type'];
            if (op_type == "request") {
                const op_type = eq[0]['op_type'];
                const userDoc = await this.checkIfaUserHasADocument(doc_id, company_id);
                if (userDoc.length == 0 && status == "approved") {
                    return this.makeResponse(404, "You dont have the requested document on your folder, please add it and try again");
                }

                share_doc_id = userDoc[0].doc_id
            }

            const rec_company_id = eq[0].sender_id

            if (rec_company_id == company_id) {
                return this.makeResponse(404, "Can't approve your own request");

            }
            let reqStatus = "inReview"
            let newShareLog: any = {
                status
            };
            if (status == "approved") {
                newShareLog.doc_id = share_doc_id;
            }

            const insertedShareLog = await this.updateData('document_share_log_docs', `request_id='${request_id}' AND doc_id='${doc_id}'`, newShareLog);
            const pendingDocs = await this.selectDataQuery("document_share_log_docs", `request_id='${request_id}' AND status='pending' OR status='inReview' `)

            if (pendingDocs.length == 0) {
                reqStatus = "approved"
            }
            const shareLog = {
                status: reqStatus,
                receiver_id: company_id
            };


            await this.updateData('document_share_log', `request_id='${request_id}'`, shareLog);

            if (reqStatus == "approved") {
                this.AddConnection(company_id, rec_company_id)
                const cInfo: any = await this.getCompanyProfile(rec_company_id)
                const cEmail = cInfo[0]['email']
                this.sendEmail("DOCUMENTS_APPROVED", cEmail)
            }

            return this.makeResponse(100, "Document status has been updated");
        } catch (error) {
            console.log(error)
            return this.makeResponse(203, "Error accepting document");
        }
    }


    async updateDocumentShareLog(logId: any, data: any) {
        try {
            const { request_id, requested_by, receiver, requested_documents, status } = data;
            const updates = [];

            // Validate required fields
            if (!request_id && !requested_by && !receiver && !requested_documents && !status) {
                return this.makeResponse(400, "No fields to update");
            }

            if (request_id) updates.push(`request_id = '${request_id}'`);
            if (requested_by) updates.push(`requested_by = '${requested_by}'`);
            if (receiver) updates.push(`receiver = '${receiver}'`);
            if (requested_documents) updates.push(`requested_documents = '${requested_documents}'`);
            if (status) updates.push(`status = '${status}'`);

            const updateString = updates.join(', ');

            await this.updateData('document_share_log', `log_id = '${logId}'`, updateString);
            return this.makeResponse(100, "Document share log updated successfully");
        } catch (error) {
            console.error("Error in updateDocumentShareLog:", error);
            return this.makeResponse(203, "Error updating document share log");
        }
    }

    async deleteDocumentShareLog(logId: any) {
        try {
            await this.updateData('document_share_log', `log_id = '${logId}'`, { deleted: true });
            return this.makeResponse(100, "Document share log deleted successfully");
        } catch (error) {
            console.error("Error in deleteDocumentShareLog:", error);
            return this.makeResponse(203, "Error deleting document share log");
        }
    }

    async checkIfaUserHasADocument(doc_type: any, company_id: string) {
        return await this.selectDataQuery('documents', `doc_type = '${doc_type}' AND  owner_id = '${company_id}'`);
    }


    async getDocumentShareLogById(logId: any) {
        try {
            let shareLogs: any = []
            const documents = await this.selectDataQuery("document_share_log", `request_id = '${logId}'`);
            if (documents.length > 0) {
                const op_type = documents[0]['op_type']
                if (op_type == "request") {
                    shareLogs = await this.requestLog(logId)
                } else {
                    shareLogs = await this.ShareLog(logId)
                }
            }

            if (shareLogs.length > 0) {
                let rsp_object = documents[0]
                const sender_company_id = documents[0].sender_id
                const receiver = documents[0].receiver_id != "" ? documents[0].receiver_id : documents[0].receiver_email

                const companyInfoA = await this.selectDataQuery("company", `company_id='${sender_company_id}'`)
                const companyInfoB = await this.selectDataQuery("company", `company_id='${receiver}' OR contact_email='${receiver}'`)

                const sender_name = companyInfoA[0]['company_name']
                const receiver_name = companyInfoB.length > 0 ? companyInfoB[0]['company_name'] : documents[0].receiver_email
                rsp_object.sender_name = sender_name
                rsp_object.receiver_name = receiver_name

                return this.makeResponse(100, rsp_object, shareLogs);
            } else {
                return this.makeResponse(404, "Document share log not found");
            }
        } catch (error) {
            console.error("Error in getDocumentShareLogById:", error);
            return this.makeResponse(203, "Error fetching document share log");
        }
    }


    async shareHistory(data: any) {
        try {
            const company_id = data.company_id;
            const user_id = data.user_id;
            const user = await this.getUserByStaffId(user_id, company_id);
            if (user.length == 0) {
                return this.makeResponse(100, "user not found", []);
            }

            const userEmail = user[0]['email'];
            const recId = user[0]['user_id'];

            const q = `(SELECT * FROM document_share_log WHERE  receiver_email = '${userEmail}' OR sender_id= '${company_id}' OR  receiver_id='${company_id}' ORDER BY created_on desc)`;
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


    async ApprovalRequests(data: any) {
        try {
            const company_id = data.company_id;
            const user_id = data.user_id;
            const user = await this.getUserByStaffId(user_id, company_id);
            if (user.length == 0) {
                return this.makeResponse(100, "user not found", []);
            }

            const userEmail = user[0]['email'];
            const recId = user[0]['user_id'];

            // const q = `(SELECT * FROM document_share_log WHERE  receiver_email = '${userEmail}' OR sender_id= '${company_id}' OR  receiver_id='${company_id}' ORDER BY created_on desc)`;
            const q = `(SELECT * FROM document_share_log WHERE  (receiver_email = '${userEmail}' OR  receiver_id='${company_id}') AND status!='rejected' AND status != 'approved' ORDER BY created_on desc)`;
            let documentLogs = await this.callRawQuery(q);



            let respArray = []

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

                const sender = await this.getCompanyData(documentLogs[i]['sender_id'])
                const receiver = await this.getCompanyDataByEmailOrid(documentLogs[i]['receiver_email'], documentLogs[i]['receiver_id'])
                doc['op_type'] = op_type
                doc['sender'] = sender
                doc['receiver'] = receiver
                doc['documents'] = document;
                respArray.push(doc)
            }

            return this.makeResponse(100, "Success", respArray);
        } catch (error) {
            console.error("Error in getAllDocumentShareLogs:", error);
            return this.makeResponse(203, "Error generating report");
        }
    }



    async companyProfile(company_id: string) {
        try {
            //const companyInfo = await this.getCompanyProfile(company_id)
            const companyInfo = await this.selectDataQuery("company", `company_id='${company_id}'`)

            if (companyInfo.length == 0) {
                //  return this.makeResponse(404, "company not found", []);
            }

            const shares = await this.selectDataQuery("company_share_holders", `company_id='${company_id}'`)
            //const directors = await this.selectDataQuery("company_directors", `company_id='${company_id}'`)
            const secretary = await this.selectDataQuery("company_directors", `company_id='${company_id}' AND role='secretary'`)
            const directors = await this.selectDataQuery("company_directors", `company_id='${company_id}' AND role='director'`)


            //incoporation data
            const incoporation_doc_id = "1000"
            const share_reg = "1001"
            const proof = "1005"

            let date_of_incorporation = ""
            let entity_type = ""
            let address_details = ""


            let register_number = ""
            let share_capital = ""
            const certInfo: any = await this.customeInfo(company_id, incoporation_doc_id)
            if (certInfo.length > 0) {
                date_of_incorporation = certInfo[0]['date_of_incorporation'] || ""
                entity_type = certInfo[0]['entity_type'] || ""
                register_number = certInfo[0]['registration_number'] || ""

            }

            const share_regInfo: any = await this.customeInfo(company_id, share_reg)
            if (share_regInfo.length > 0) {
                share_capital = share_regInfo[0]['share_capital'] || ""

            }

            const proofInfo: any = await this.customeInfo(company_id, proof)
            if (proofInfo.length > 0) {
                address_details = proofInfo[0]['address_details'] || ""

            }

            let company = companyInfo[0]


            const companyProfile = {
                ...company,
                "entity_name": company.company_name,
                "entity_type": entity_type,
                "date_of_incorporation": date_of_incorporation,
                "register_number": register_number,
                "share_capital": share_capital,
                "shareholders": shares,
                "directors": directors,
                "secretary": secretary,
                "address": address_details
            }


            return this.makeResponse(100, "Success", companyProfile);
        } catch (error) {
            console.error("Error in getAllDocumentShareLogs:", error);
            return this.makeResponse(203, "Error fetching document share logs");
        }
    }

    //folders


    async getFolders(company_id: any) {
        const documents = await this.selectDataQuery("folders", `company_id = '${company_id}'`);
        return this.makeResponse(100, "success", documents);

    }

    async getDocumentsInFolder(folder_id: any) {
        const documents = await this.selectDataQuery("documents", `folder_id = '${folder_id}'`);
        return this.makeResponse(100, "success", documents);

    }


    async createFolder(data: any) {
        const { folder_name, company_id } = data;
        const folder_id = "f" + this.getRandomString()

        try {
            const folder_merge_id = folder_name + company_id
            const result = await this.insertData('folders', {
                folder_name, company_id, folder_id, folder_merge_id
            });
            if (result === false) {
                return this.makeResponse(203, "Updating folder failed");
            }
            return this.makeResponse(100, "folder updated successfully");
        } catch (error) {
            console.error("Error updating folder:", error);
            return this.makeResponse(203, "Error updating folder");
        }
    }


    // Update a folder by ID
    async editFolder(data: any) {
        const { folder_name, folder_id } = data;
        try {
            const result = await this.updateData('folders', `folder_id='${folder_id}'`, {
                folder_name
            });
            if (result === false) {
                return this.makeResponse(203, "Updating folder failed");
            }
            return this.makeResponse(100, "folder updated successfully");
        } catch (error) {
            console.error("Error updating folder:", error);
            return this.makeResponse(203, "Error updating folder");
        }
    }


    async deleteFolder(data: any) {
        const {folder_id} = data
        try {
            const result = await this.callQuery(`DELETE FROM folders WHERE folder_id='${folder_id}'`);
            if (result === false) {
                return this.makeResponse(203, "Deleting folder failed");
            }
            return this.makeResponse(100, "folder deleted successfully");
        } catch (error) {
            console.error("Error deleting folder:", error);
            return this.makeResponse(203, "Error deleting folder");
        }
    }



}

export default Documents;
