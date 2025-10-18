import Model from "../helpers/model";
import jwt from 'jsonwebtoken';
import crypto from 'crypto';
import { error } from "console";
import { register } from "module";
import SUMSUB from "../helpers/sumsub";
import { userInfo } from "os";
import PDFUtility from '../helpers/PDFUtility';

const sumsub = new SUMSUB()

class User extends Model {
    excepted: any = null;

    constructor() {
        super('users'); // Assuming 'users' is the table name
        this.excepted = ["gmail.com", "yahoo.com"]
    }

    async SendOTP(data: any) {
        const { contact, user_type, director_id } = data;
        let otp;
        if (this.isEmail(contact)) {
            otp = await this.getOTP(contact, director_id, 'otp', 'email');
            await this.sendEmail("EMAIL_VERIFICATION", contact, "", otp, [], otp);
        } else if (this.isPhone(contact)) {
            otp = await this.getOTP(contact, director_id, 'otp', 'phone');
            const message = 'UNIFIF verification code is ' + otp
            await this.sendAFSMS(contact, message);
        } else {
            return this.makeResponse(203, "Invalid send to contact");
        }
        return this.makeResponse(100, "Request sent");
    }

    async validatDirectorOTP(data: any) {
        const { contact, otp } = data;
        const otpRs = await this.selectDataQuery("user_otp", `email = '${contact}' AND otp = ${otp} `);
        if (otpRs.length == 0) {
            return this.makeResponse(203, "OTP not found");
        }
        const user_id = otpRs[0].user_id
        const send_to = otpRs[0].send_to
        let updates: any = {}
        if (send_to == 'email') {
            updates.email_verified = 'yes'
        } else {
            updates.phone_verified = 'yes'
        }


        await this.updateData('company_directors', `user_id = '${user_id}'`, updates);
        await this.updateData('company_share_holders', `user_id = '${user_id}'`, updates);
        return this.makeResponse(100, "User contact verified");

    }




    async requestMerge(data: any) {
        try {
            const { user_id, message, connection_id, domain, company_id } = data;
            const request_id = "M" + this.getRandomString();
            const secCompany: any = await this.callQuery(`select * from connections t INNER JOIN company c ON t.company_b_id=c.company_id where connection_id='${connection_id}' AND t.connection_manager='${company_id}' AND c.domain='${domain}'`)
            const mainCompany: any = await this.callQuery(`select * from company where domain='${domain}' AND is_connection='no'`)


            if (secCompany.length == 0) {
                return this.makeResponse(404, "Connection not found");
            }

            if (mainCompany.length == 0) {
                return this.makeResponse(404, "There is no main company for this domain");
            }

            const secCompanyId = secCompany[0]['company_b_id']
            const primary_company_id = mainCompany[0]['company_id']
            const contact_email = mainCompany[0]['contact_email']
            const company_name = mainCompany[0]['company_name']

            if (primary_company_id == company_id) {
                return this.makeResponse(404, "Requester and receiver are the same");

            }
            const conCompanyDocs: any = await this.callQuery(`select * from documents where owner_id='${secCompanyId}'`)

            if (conCompanyDocs.length == 0) {
                return this.makeResponse(404, "No documents uploaded for the merge");

            }
            const insertData: any = {
                request_id: request_id,
                user_id: user_id,
                company_id: secCompanyId,
                domain: domain,
                connection_id,
                primary_company_id,
                status: 'pending'
            };

            this.sendEmail("FOLDER_MERGE_REQUEST", contact_email, company_name);


            await this.insertData('connection_merge_requests', insertData);
            return this.makeResponse(100, "Merge request created successfully");
        } catch (error) {
            console.log(error)
            return this.makeResponse(203, "Error sending request");

        }
    }

    // Method to approve a merge request
    async approveMerge(data: any) {
        const { request_id, company_id, user_id } = data
        const mergeRequest = await this.selectDataQuery('connection_merge_requests', `request_id = '${request_id}'`);
        if (mergeRequest.length == 0) {
            return this.makeResponse(203, "Merge request not found");
        }
        const mergeRequestCompany = mergeRequest[0]['primary_company_id']
        const mergeCompanyrequesterId = mergeRequest[0]['company_id']

        if (company_id != mergeRequestCompany) {
            return this.makeResponse(203, "You are not authorised to perfom this action");
        }
        const sender = await this.getCompanyData(company_id)
        const senderEmail = sender[0].contact_email
        const company_name = sender[0].company_name

        //  const sender = await this.getCompanyData(mergeCompanyrequesterId)


        const connectionId = mergeRequest[0]['connection_id']
        const connection = await this.selectDataQuery('connections', `connection_id = '${connectionId}'`);

        const conCompanyDocs: any = await this.callQuery(`select * from documents where owner_id='${mergeCompanyrequesterId}'`)
        for (let i = 0; i < conCompanyDocs.length; i++) {
            //check if the main company ha the document
            const docType = conCompanyDocs[i]['doc_type']
            const doc_id = conCompanyDocs[i]['doc_id']

            const getMainCompDoc: any = await this.callQuery(`select * from documents where owner_id='${company_id}' AND docType='${docType}'`)
            if (getMainCompDoc.length == 0) {
                const docUpdate: any = {
                    owner_id: company_id
                };
                await this.updateData('documents', `doc_id = '${doc_id}'`, docUpdate);

                const compUpdate: any = {
                    comp_status: 'merged'
                };
                await this.updateData('company', `company_id = '${mergeCompanyrequesterId}'`, compUpdate);
            }
        }

        const updates: any = {
            status: 'approved',
            approved_by: user_id
        };


        this.sendEmail("MERGE_COMPLETE", senderEmail, company_name);

        await this.updateData('connection_merge_requests', `request_id = '${request_id}'`, updates);
        return this.makeResponse(100, "Merge request approved successfully");
    }

    // Method to get merge requests
    async getMergeRequests(data: any) {
        const { domain, company_id } = data;
        let whereClause = `company_id = '${company_id}' OR primary_company_id='${company_id}'`;
        let mergeRequests = await this.selectDataQuery('connection_merge_requests', whereClause);
        if (mergeRequests.length == 0) {
            return this.makeResponse(204, "No merge requests found");
        }
        for (let i = 0; i < mergeRequests.length; i++) {
            const sender = await this.getCompanyData(mergeRequests[i]['company_id'])
            const receiver = await this.getCompanyData(mergeRequests[i]['primary_company_id'])
            mergeRequests[i]['sender'] = sender
            mergeRequests[i]['receiver'] = receiver
        }
        return this.makeResponse(100, "Merge requests retrieved", mergeRequests);
    }

    async approveAction(id: any) {
        const otpRs = await this.selectDataQuery("user_otp", `otp = '${id}' `);
        if (otpRs.length == 0) {
            return this.makeResponse(203, "OTP not found");
        }
        const user_id = otpRs[0].user_id
        const updates: any = {
            status: 'active',
            email_verified: 'yes'
        };
        await this.updateData('users', `user_id = '${user_id}'`, updates);
        return this.makeResponse(100, "User email verified");
    }

    async validateOTP(data: any) {
        const { email, otp } = data;
        const otpRs = await this.selectDataQuery("user_otp", `email = '${email}' AND otp = ${otp} `);
        if (otpRs.length == 0) {
            return this.makeResponse(203, "OTP not found");
        }
        const user_id = otpRs[0].user_id
        const updates: any = {
            status: 'active',
            email_verified: 'yes'
        };

        await this.updateData('users', `user_id = '${user_id}'`, updates);
        return this.makeResponse(100, "User email verified");

    }

    async switchCompany(data: any) {
        const { newCompanyId, userId } = data;

        try {
            const users = await this.selectDataQuery("users", `user_id = '${userId}'`);
            const user = users.length > 0 ? users[0] : null;

            if (!user) {
                return this.makeResponse(203, "User not found");
            }


            let company = await this.getUserCompany(newCompanyId, userId)
            if (company.length == 0) {
                return this.makeResponse(404, "No company found");
            }

            const userCompany = company[0]
            const company_id = userCompany.company_id
            const staff_id = userCompany.staff_id

            if (staff_id == undefined || staff_id == "") {
                return this.makeResponse(303, "No staff ID found");
            }

            if (company_id == undefined || company_id == "") {
                return this.makeResponse(304, "No company ID found");
            }



            const jwts: any = process.env.JWT_SECRET
            const token = jwt.sign({ id: staff_id, user_id: userId, company_id }, jwts, {
                expiresIn: 86400 // 24 hours
            });


            const response = { ...user, company: userCompany, jwt: token };
            return this.makeResponse(100, "Login successful", response);
        } catch (error) {
            console.error("Error in login:", error);
            return this.makeResponse(203, "Error logging in");
        }
    }

    async login(data: any) {
        const { email, password } = data;

        try {
            // Fetch user by 
            const users = await this.selectDataQuery("users", `email = '${email}'`);
            const user = users.length > 0 ? users[0] : null;

            if (!user) {
                return this.makeResponse(203, "User not found");
            }

            // Verify the password
            if (!this.verifyPassword(password, user.password)) {
                return this.makeResponse(203, "Invalid password");
            }

            let user_id = user.user_id
            let first_name = user.first_name
            const email_verified = user.email_verified
            if (email_verified == "no") {
                const otp = await this.getOTP(email, user_id, 'code');
                this.sendEmail("EMAIL_VERIFICATION", email, first_name, otp, [], otp);
                return this.makeResponse(300, "Email is not verified, please verifiy your email to continue");

            }
            let staff_id = ""
            let company_id = ""
            let userCompany: any = {}
            let company = await this.getUserCompanies(user_id);
            if (company.length == 0) {
                return this.makeResponse(301, "No company profile attached to account");
            }

            if (company.length > 1) {
                if (data.company_id == undefined || data.company_id == "") {
                    return this.makeResponse(301, "Please select a company and resend the request with company_id", company);
                }
                company_id = data.company_id
                company = await this.getUserCompany(company_id, user_id)
            }

            userCompany = company[0]
            company_id = userCompany.company_id
            staff_id = userCompany.staff_id

            if (staff_id == undefined || staff_id == "") {
                return this.makeResponse(303, "No staff ID found");
            }

            if (company_id == undefined || company_id == "") {
                return this.makeResponse(304, "No compnay ID found");
            }





            const jwts: any = process.env.JWT_SECRET
            const token = jwt.sign({ id: staff_id, user_id, company_id }, jwts, {
                expiresIn: 86400 // 24 hours
            });


            const response = { ...user, company: userCompany, jwt: token };

            return this.makeResponse(100, "Login successful", response);
        } catch (error) {
            console.error("Error in login:", error);
            return this.makeResponse(203, "Error logging in");
        }
    }

    async getAllUsers() {
        return await this.callQuery("select * from users order by id desc");
    }
    async getProfile(data: any) {

        return await this.getInformationUser(data.user_id);
    }



    async changePassword(data: any) {
        const { oldPassword, staff_id, newPassword } = data;
        const hashedOldPassword = this.hashPassword(oldPassword);
        const hashedNewPassword = this.hashPassword(newPassword);

        const existingUser = await this.getLoggedInUser(staff_id, hashedOldPassword);
        if (existingUser.length == 0) {
            return this.makeResponse(401, "Auth error");
        }
        const email = existingUser[0].email
        const user_id = existingUser[0].user_id
        const first_name = existingUser[0].first_name
        const updates: any = {
            password: hashedNewPassword
        };
        await this.updateData('users', `user_id = '${user_id}'`, updates);
        this.sendEmail("CHANGE_PASSWORD", email, first_name);
        return this.makeResponse(100, "success");
    }

    async resetPasswordRequest(data: any) {
        try {
            const { email } = data;

            const existingUser = await this.getUserByEmail(email);
            if (existingUser.length == 0) {
                return this.makeResponse(404, "email not found");
            }


            const user_id = existingUser[0].user_id
            const first_name = existingUser[0].first_name
            const otp = await this.getOTP(email, user_id);
            this.sendEmail("RESET_PASSWORD_REQUEST", email, first_name, otp);
            return this.makeResponse(100, "success");
        } catch (err) {
            console.log(err)
            return this.makeResponse(203, "Error sending request");

        }
    }

    async resetPassword(data: any) {
        const { otp, email, newPassword } = data;
        const hashedNewPassword = this.hashPassword(newPassword);

        const otpRs = await this.selectDataQuery("user_otp", `email = '${email}' AND otp = ${otp} `);
        if (otpRs.length == 0) {
            return this.makeResponse(203, "OTP not found");
        }
        const user_id = otpRs[0]['user_id']

        const existingUser = await this.getUserById(user_id);
        if (existingUser.length == 0) {
            return this.makeResponse(404, "User Id not found" + user_id);
        }
        const first_name = existingUser[0].first_name
        const updates: any = {
            password: hashedNewPassword
        };
        await this.updateData('users', `user_id = '${user_id}'`, updates);
        this.sendEmail("RESET_PASSWORD_COMPLETE", email, first_name);
        return this.makeResponse(100, "success");
    }




    async verifyCode(data: any) {
        const { code } = data;
        const otpRs = await this.selectDataQuery("user_otp", `otp = '${code}' `);
        if (otpRs.length == 0) {
            return this.makeResponse(203, "code not found");
        }
        const user_id = otpRs[0].user_id
        const updates: any = {
            status: 'active',
            email_verified: 'yes'
        };

        await this.updateData('users', `user_id = '${user_id}'`, updates);
        return this.makeResponse(100, "User email verified");

    }




    async resendOTP(data: any) {
        try {
            const { email } = data;
            const existingUser = await this.getUserByEmail(email);
            if (existingUser.length == 0) {
                const otp = await this.getOTP(email, email);
                this.sendEmail("RESEND_OTP", email, "", otp);
                return this.makeResponse(100, "single on email sent");
            }
            const user_id = existingUser[0].user_id
            const first_name = existingUser[0].first_name
            const otp = await this.getOTP(email, user_id);
            this.sendEmail("RESEND_OTP", email, first_name, otp);
            return this.makeResponse(100, "success");
        } catch (err) {
            console.log(err)
            return this.makeResponse(203, "Error sending request");
        }
    }


    async addUser(data: any) {
        const { email, first_name, last_name, company_name, password, domain, phone_number, country_code } = data;

        if (!email || !first_name || !last_name || !password || !domain || !company_name) {
            return this.makeResponse(400, "Required fields are missing");
        }


        const hashedPassword = this.hashPassword(password);
        const existingUser = await this.getUserByEmail(email);
        if (existingUser.length > 0) {
            return this.makeResponse(404, "Email already exists");
        }

        if (password.length < 8) {
            return this.makeResponse(203, "Password should be atleast 8 characters");
        }
        if (phone_number.length < 6) {
            return this.makeResponse(203, "Invalid phone number");
        }

        const countryInfo = await this.getCountryById(country_code);
        if (countryInfo.length == 0) {
            return this.makeResponse(203, "Country code not supported");
        }
        console.log("countryInfo", countryInfo)
        // will inquire on this
        //const countryName = countryInfo[0]['name'];

        const countryName = countryInfo[0]['id'];

        const cleanDomain = this.validateAndCleanDomain(domain);

        const isValidDomain = this.validateDomain(cleanDomain);
        if (!isValidDomain) {
            return this.makeResponse(400, "Invalid company domain. domain should be in a format like example.com");
        }
        const emailDomain = email.split('@')[1];




        //    if (!this.excepted.includes(emailDomain)) {
        if (!cleanDomain || !this.doesEmailDomainMatch(email, cleanDomain)) {
            return this.makeResponse(400, `User email should belong to the domain: ${cleanDomain}`);
        }
        //  }
        if (!this.excepted.includes(emailDomain)) {
            const domainInfo: any = await this.getMainCompany(cleanDomain);
            if (domainInfo.length > 0) {
                const is_email_verified = domainInfo[0]['email_verified']
                if (is_email_verified == 'yes') {
                    return this.makeResponse(404, "company domain aleady exists");
                }
            }
        }



        const user_id = "U" + this.getRandomString();
        const otp = await this.getOTP(email, user_id);
        const newUser = {
            user_id,
            phone_number,
            country: countryName,
            email,
            first_name,
            last_name,
            password: hashedPassword
        };

        const insertedUser = await this.insertData('users', newUser);
        const company_id = "C" + this.getRandomString();

        const newCompany = {
            company_id,
            company_name,
            domain: cleanDomain,
            address: "",
            contact_email: email,
            country: countryName,
            country_code: country_code,
            company_number: "",
            director_name: first_name,
            director_id_number: user_id,
            contact_user_id: user_id
        };



        const insertedCompany = await this.insertData('company', newCompany);
        this.createFolder("KYB", company_id)

        const newCompanyInfo = {
            staff_id: `ST${this.getRandomString()}`,
            company_id,
            user_id,
            role: 'admin'
        };
        const insertedCompanyMember = await this.insertData('company_members', newCompanyInfo);


        if (insertedUser !== false) {
            this.sendEmail("REGISTRATION", email, first_name, otp);
            return this.makeResponse(100, "User added successfully", newUser);
        } else {
            return this.makeResponse(203, "Inserting data failed");
        }
    }



    async deleteShareHolder(data: any) {
        try {
            const { share_holder_id, user_id } = data
            const userInfo = await this.selectDataQuery(`company_share_holders`, `user_id='${share_holder_id}'`)
            if (userInfo.length == 0) {
                return this.makeResponse(404, "item not found");
            }

            await this.deleteData('company_share_holders', `user_id = '${share_holder_id}'`);
            return this.makeResponse(100, "item deleted successfully");
        } catch (error) {
            console.error("Error in deleteUser:", error);
            return this.makeResponse(203, "Error deleting user");
        }
    }


    async deleteDirector(data: any) {
        try {
            const { director_id, user_id } = data
            const userInfo = await this.selectDataQuery(`company_directors`, `user_id='${director_id}'`)
            if (userInfo.length == 0) {
                return this.makeResponse(404, "item not found");
            }
            await this.deleteData('company_directors', `user_id = '${director_id}'`);
            return this.makeResponse(100, "item deleted successfully");
        } catch (error) {
            console.error("Error in deleteUser:", error);
            return this.makeResponse(203, "Error deleting user");
        }
    }

    async editShareHolder(data: any) {
        try {
            const { full_name, email, share_holder_id, shares, entity_type } = data;
            let updates: any = {};

            const userInfo = await this.selectDataQuery(`company_share_holders`, `user_id='${share_holder_id}'`)
            if (userInfo.length == 0) {
                return this.makeResponse(404, "item not found");
            }


            if (full_name) updates.full_name = full_name;
            if (entity_type) updates.entity_type = entity_type;
            if (email) updates.email = email;
            if (shares) updates.shares = shares;
            await this.updateData('company_share_holders', `user_id = '${share_holder_id}'`, updates);
            return this.makeResponse(100, "editing successful");
        } catch (error) {
            console.error("Error in updateUser:", error);
            return this.makeResponse(203, "Error updating user");
        }
    }

    async editDirector(data: any) {
        try {
            const { email, full_name, phone_number, director_id, company_id } = data;
            const updates: any = {};
            const userInfo = await this.selectDataQuery(`company_directors`, `user_id='${director_id}'`)
            if (userInfo.length == 0) {
                return this.makeResponse(404, "item not found");
            }
            if (full_name) updates.full_name = full_name;
            if (email) updates.email = email;
            if (phone_number) updates.phone_number = phone_number;
            await this.updateData('company_directors', `user_id = '${director_id}'`, updates);
            return this.makeResponse(100, "editing successful");
        } catch (error) {
            console.error("Error in updateUser:", error);
            return this.makeResponse(203, "Error updating user");
        }
    }

    async addShareHolder(data: any) {
        try {

            const { full_name, user_id, shares, entity_type, company_id } = data;
            const email = data.email || ""
            const phone_number = data.phone_number || ""
            if (!shares || !entity_type) {
                return this.makeResponse(400, "Required fields are missing");
            }


            const companyInfo = await this.getUserByStaffId(user_id, company_id);
            if (companyInfo.length == 0) {
                //  return this.makeResponse(400, "User not found in company");
            }
            const newUserId = "sh" + this.getRandomString();


            const newUser = {
                user_id: newUserId,
                company_id,
                phone_number,
                email,
                full_name,
                shares,
                entity_type
            };

            const insertedUser = await this.insertData('company_share_holders', newUser);



            if (insertedUser !== false) {
                return this.makeResponse(100, "User added successfully", newUser);
            } else {
                return this.makeResponse(203, "Inserting data failed");
            }
        } catch (error: any) {
            console.log("error", error)
            return this.makeResponse(203, "error Inserting data");

        }
    }

    async addDirector(data: any) {

        const { email, full_name, phone_number, role, user_id, company_id } = data;

        if (!email || !full_name) {
            return this.makeResponse(400, "Required fields are missing");
        }


        const companyInfo = await this.getUserByStaffId(user_id, company_id);
        if (companyInfo.length == 0) {
            // return this.makeResponse(400, "User not found in company");
        }
        const newUserId = "dr" + this.getRandomString();


        const newUser = {
            user_id: newUserId,
            company_id,
            phone_number,
            email,
            role,
            full_name
        };

        const insertedUser = await this.insertData('company_directors', newUser);



        if (insertedUser !== false) {
            return this.makeResponse(100, "User added successfully", newUser);
        } else {
            return this.makeResponse(203, "Inserting data failed");
        }
    }


    async getDirectors(companyId: string) {
        let companies: any = await this.callQuery(`select * from company_directors where company_id = '${companyId}'`);
        for (let i = 0; i < companies.length; i++) {
            const id = companies[i]['user_id']
            companies[i]['documents'] = await this.getUserDocuments(id);
            //companies[i]['documents'] = await this.selectDataQuery(`documents`, `owner_id='${id}'`)
        }
        return companies;
    }

    async getShareHolders(companyId: string) {
        const companies: any = await this.callQuery(`select * from company_share_holders where company_id = '${companyId}'`);
        for (let i = 0; i < companies.length; i++) {
            const id = companies[i]['user_id']
            companies[i]['documents'] = await this.getUserDocuments(id);
        }
        return companies;
    }


    async getUserDocuments(id: any) {
        let docs = await this.selectDataQuery(`documents`, `owner_id='${id}'`)
        for (let i = 0; i < docs.length; i++) {
            const doc_id = docs[i]['doc_id']
            docs[i]['custome_fields'] = await this.GetCustomeFields(doc_id)
        }
        return docs;
    }


    async addUserToCompany(data: any) {
        try {

            const { email, first_name, last_name, phone_number, user_id, company_id, role, country_code } = data;

            if (!email || !first_name || !last_name) {
                return this.makeResponse(400, "Required fields are missing");
            }

            const password = this.getRandomString();
            const hashedPassword = this.hashPassword(password);

            const existingUser = await this.getUserByEmail(email);

            let newUserId = "U" + this.getRandomString();
            const otp = await this.getOTP(email, newUserId, 'code');
            if (existingUser.length > 0) {
                newUserId = existingUser[0].user_id
            }

            const userCompany = await this.getUserCompany(company_id, newUserId);
            if (userCompany.length > 0) {
                return this.makeResponse(400, "User profile already attached to this company");
            }




            const companyInfo = await this.selectDataQuery('company', `company_id='${company_id}'`)
            if (companyInfo.length == 0) {
                return this.makeResponse(404, "company id not found");
            }
            const domain = companyInfo[0].domain


            const cleanDomain = this.validateAndCleanDomain(domain);
            const emailDomain = email.split('@')[1];
            if (!this.excepted.includes(emailDomain)) {
                if (!cleanDomain || !this.doesEmailDomainMatch(email, cleanDomain)) {
                    //return this.makeResponse(400, `User email should belong to the domain: ${cleanDomain}`);
                }
            }





            const newUser = {
                user_id: newUserId,
                phone_number,
                country: country_code,
                email,
                first_name,
                last_name,
                password: hashedPassword
            };

            if (existingUser.length == 0) {
                const insertedUser = await this.insertData('users', newUser);
            }


            const newCompanyInfo = {
                staff_id: `ST${this.getRandomString()}`,
                company_id,
                user_id: newUserId,
                role,
                added_by: user_id
            };
            const insertedCompanyMember = await this.insertData('company_members', newCompanyInfo);
            if (existingUser.length == 0) {
                this.sendEmail("STAFF_REGISTRATION", email, first_name, password, "", otp);
            } else {
                this.sendEmail("STAFF_REGISTRATION_EXISTING", email, first_name, password, "", otp);

            }
            return this.makeResponse(100, "User added successfully", newUser);

        } catch (error) {
            console.log(`error ${error}`)
            return this.makeResponse(203, "Inserting data failed");

        }
    }


    async AddDocumentToVerify(data: any) {
        try {
            const { user_id, company_id, country_id, documents } = data;
            const updates = {};

            const existingUser = await this.getUserById(user_id);
            if (existingUser.length === 0) {
                return this.makeResponse(404, "User Id not found");
            }


            if (documents.length === 0) {
                return this.makeResponse(400, "Enter at least 1 document type");
            }

            let sentDoc = 0;

            for (let i = 0; i < documents.length; i++) {
                const doc_id = documents[i]['doc_id']
                // const fee = documents[i]['fee']
                const days = documents[i]['days']
                const verifier_id = `${company_id}${doc_id}${country_id}`
                const newCompany = {
                    company_id: company_id,
                    verifier_id,
                    days,
                    country_id,
                    doc_id,
                    submitted_by: user_id
                };
                const isVerifyDocument = await this.selectDataQuery(`verifiers`, `verifier_id='${verifier_id}'`)
                if (doc_id != undefined && isVerifyDocument.length == 0) {
                    const insertedCompany = await this.insertData('verifiers', newCompany);
                    sentDoc = sentDoc + 1;
                }
            }

            if (sentDoc > 0) {
                return this.makeResponse(100, "Application submitted");
            } else {
                return this.makeResponse(203, "No documents attached");

            }
        } catch (error) {
            console.error("Error in updateUser:", error);
            return this.makeResponse(500, "Error adding user");
        }
    }

    async deleteDocumentFromVerification(data: any) {
        try {
            const { user_id, company_id, verifier_id } = data;
            const updates = {};

            const existingUser = await this.getUserById(user_id);
            if (existingUser.length === 0) {
                return this.makeResponse(404, "User Id not found");
            }
            const isVerifyDocument = await this.selectDataQuery(`verifiers`, `verifier_id='${verifier_id}'`)
            if (isVerifyDocument.length == 0) {
                return this.makeResponse(100, "Document verifier id not found");
            }
            let otp = this.generateRandom4DigitNumber().toString();
            const deletedVerifierId = "DEL_" + verifier_id + otp
            const updatesC: any = {
                status: "deleted",
                verifier_id: deletedVerifierId
            };


            await this.updateData('verifiers', `verifier_id = '${verifier_id}'`, updatesC);
            return this.makeResponse(100, "Document verifiation deactivated");

        } catch (error) {
            console.error("Error in updateUser:", error);
            return this.makeResponse(500, "Error adding user");
        }
    }


    async applyToBeVerifier(data: any) {
        try {
            const { user_id, company_id, country_id, documents } = data;
            const updates = {};

            const existingUser = await this.getUserById(user_id);
            if (existingUser.length === 0) {
                return this.makeResponse(404, "User Id not found");
            }


            if (documents.length === 0) {
                return this.makeResponse(400, "Enter at least 1 document type");
            }

            let sentDoc = 0;

            for (let i = 0; i < documents.length; i++) {
                const doc_id = documents[i]['doc_id']
                // const fee = documents[i]['fee']
                const days = documents[i]['days']
                const verifier_id = `${company_id}${doc_id}${country_id}`
                const newCompany = {
                    company_id: company_id,
                    verifier_id,
                    days,
                    country_id,
                    doc_id,
                    submitted_by: user_id
                };
                const isVerifyDocument = await this.selectDataQuery(`verifiers`, `verifier_id='${verifier_id}'`)
                if (doc_id != undefined && isVerifyDocument.length == 0) {
                    const insertedCompany = await this.insertData('verifiers', newCompany);
                    sentDoc = sentDoc + 1;
                }

            }

            if (sentDoc > 0) {
                const updatesC: any = {
                    verifier_status: "pending"
                };
                await this.updateData('company', `company_id = '${company_id}'`, updatesC);

                return this.makeResponse(100, "Application submitted");
            } else {
                return this.makeResponse(203, "No documents attached");

            }
        } catch (error) {
            console.error("Error in updateUser:", error);
            return this.makeResponse(500, "Error adding user");
        }
    }




    async updateUser(data: any) {
        try {
            const { first_name, user_id, country_code, last_name, phone_number, password } = data;
            const updates: any = {};


            const existingUser = await this.getUserById(user_id);
            if (existingUser.length == 0) {
                return this.makeResponse(404, "User Id not found");
            }

            if (first_name) updates.first_name = first_name;
            if (last_name) updates.last_name = last_name;
            if (country_code) updates.country = country_code;
            if (phone_number) updates.phone_number = phone_number;
            if (password) updates.password = this.hashPassword(password);

            await this.updateData('users', `user_id = '${user_id}'`, updates);
            return this.makeResponse(100, "User updated successfully");
        } catch (error) {
            console.error("Error in updateUser:", error);
            return this.makeResponse(203, "Error updating user");
        }
    }

    async removeTeamMember(data: any) {
        try {
            const { staff_id, company_id, user_id } = data
            const userCompany = await this.getUserByStaffId(staff_id, company_id);
            if (userCompany.length > 0) {
                return this.makeResponse(400, "User not found in this company");
            }
            await this.deleteData('company_members', `staff_id = '${staff_id}'`, user_id);
            return this.makeResponse(100, "Staff user deleted successfully");
        } catch (error) {
            console.error("Error in deleteUser:", error);
            return this.makeResponse(203, "Error deleting user");
        }
    }


    async deleteUser(userId: string) {
        try {
            const updates = { deleted: true }
            await this.updateData('users', `user_id = '${userId}`, updates);
            return this.makeResponse(100, "User deleted successfully");
        } catch (error) {
            console.error("Error in deleteUser:", error);
            return this.makeResponse(203, "Error deleting user");
        }
    }





    private verifyPassword(inputPassword: string, storedPasswordHash: string) {
        const inputPasswordHash = this.hashPassword(inputPassword);
        return inputPasswordHash === storedPasswordHash;
    }

    async addCompanyConnection(data: any) {
        const { company_name, email, company_id, country_code, domain, user_id } = data;

        const countryInfo = await this.getCountryById(country_code);
        if (countryInfo.length == 0) {
            return this.makeResponse(203, "Country code not supported");
        }

        // Validate required fields
        if (!company_name || !domain || !email) {
            return this.makeResponse(400, "All fields are required");
        }

        const existingUser = await this.getUserById(user_id);
        if (existingUser.length == 0) {
            return this.makeResponse(404, "User Id not found");
        }
        const first_name = existingUser[0].first_name
        const userId = existingUser[0].user_id






        const cleanDomain = this.validateAndCleanDomain(domain);

        const isValidDomain = this.validateDomain(cleanDomain);
        if (!isValidDomain) {
            return this.makeResponse(400, "Invalid company domain. domain should be in a format like example.com");
        }


        const domainInfo: any = await this.getMainCompany(cleanDomain);
        if (domainInfo.length > 100) {
            const company2Id = domainInfo[0].company_id
            if (company2Id == company_id) {
                return this.makeResponse(404, "You can't create a connection with your own domain");
            }
            const hasConnection = await this.checkCompanyConnection(company_id, company2Id);
            if (hasConnection.length > 0) {
                return this.makeResponse(404, "You already have a connection");
            }
        }


        const new_company_id = "C" + this.getRandomString();

        const newCompany = {
            company_id: new_company_id,
            company_name,
            domain: cleanDomain,
            is_connection: "yes",
            address: "",
            company_number: "",
            director_name: "",
            director_id_number: "",
            creator_company_id: company_id,
            creator_user_id: user_id,
            connection_email: email,
            contact_email: email

        };

        const insertedCompany = await this.insertData('company', newCompany);

        this.createFolder("KYB", new_company_id)

        this.AddConnection(company_id, new_company_id, "managed")
        if (insertedCompany !== false) {
            return this.makeResponse(100, "Company added successfully", newCompany);
        } else {
            return this.makeResponse(203, "Inserting company data failed");
        }
    }


    async addCompany(data: any) {
        const { company_name, address, domain, country_code, company_number, director_name, director_id_number, user_id } = data;

        // Validate required fields
        if (!company_name || !domain || !company_number || !director_name || !user_id) {
            return this.makeResponse(400, "All fields are required");
        }

        const existingUser = await this.getUserById(user_id);
        if (existingUser.length == 0) {
            return this.makeResponse(404, "User Id not found");
        }
        const first_name = existingUser[0].first_name
        const userId = existingUser[0].user_id



        const countryInfo = await this.getCountryById(country_code);
        if (countryInfo.length == 0) {
            return this.makeResponse(203, "Country code not supported");
        }

        const cleanDomain = this.validateAndCleanDomain(domain);

        const isValidDomain = this.validateDomain(cleanDomain);
        if (!isValidDomain) {
            return this.makeResponse(400, "Invalid company domain. domain should be in a format like example.com");
        }

        const domainInfo = await this.getCompanyByDomain(cleanDomain);
        if (domainInfo.status === 100) {
            return this.makeResponse(404, "company domain aleady exists");
        }


        const company_id = "C" + this.getRandomString();

        const newCompany = {
            company_id,
            company_name,
            domain,
            address,
            company_number,
            director_name,
            director_id_number,
            contact_user_id: userId
        };




        const insertedCompany = await this.insertData('company', newCompany);
        this.createFolder("KYB", company_id)


        const newCompanyInfo = {
            staff_id: `ST${this.getRandomString()}`,
            company_id,
            user_id: userId,
            role: 'admin'
        };
        const insertedCompanyMember = await this.insertData('company_members', newCompanyInfo);


        if (insertedCompany !== false) {
            return this.makeResponse(100, "Company added successfully", newCompany);
        } else {
            return this.makeResponse(203, "Inserting company data failed");
        }
    }

    async updateCompany(data: any) {
        try {
            const { company_name, address, company_id, social_links, company_number, domain, director_name, director_id_number } = data;
            const updates: any = {};
            const companies = await this.selectDataQuery("company", `company_id = '${company_id}'`);
            if (companies.length == 0) {
                return this.makeResponse(404, "company profile not found");
            }
            const saved_domain = companies[0]['domain']

            const domainInfo = await this.selectDataQuery("company", `domain = '${domain}'`);
            if (domainInfo.length > 0 && saved_domain != domain) {
                return this.makeResponse(404, "company domain already exists ");
            }



            if (company_name) updates.company_name = company_name;
            if (domain) updates.domain = domain;

            if (address) updates.address = address;
            if (company_number) updates.company_number = company_number;
            if (director_name) updates.director_name = director_name;
            if (director_id_number) updates.director_id_number = director_id_number;
            if (social_links) updates.social_links = social_links;
            if (domain) updates.domain = domain;


            await this.updateData('company', `company_id = '${company_id}'`, updates);
            return this.makeResponse(100, "Company updated successfully");
        } catch (error) {
            console.error("Error in updateCompany:", error);
            return this.makeResponse(203, "Error updating company");
        }
    }

    async deleteCompany(companyId: string) {
        try {
            await this.updateData('company', `company_id = '${companyId}'`, { deleted: true });
            return this.makeResponse(100, "Company deleted successfully");
        } catch (error) {
            console.error("Error in deleteCompany:", error);
            return this.makeResponse(203, "Error deleting company");
        }
    }

    async getCompanyByOwnerId(userId: string) {
        try {
            const companies: any = await this.selectDataQuery("company", `contact_user_id = '${userId}'`);
            if (companies.length > 0) {
                return this.makeResponse(100, "Company fetched successfully", companies);
            } else {
                return this.makeResponse(404, "Company not found");
            }
        } catch (error) {
            console.error("Error in getCompanyById:", error);
            return this.makeResponse(203, "Error fetching company");
        }
    }

    async getCompanyByStaff(company_id: string) {
        try {
            const companies: any = await this.callQuery(`select * from company_members m INNER JOIN users u on m.user_id=u.user_id where m.company_id='${company_id}' `)
            if (companies.length > 0) {
                return this.makeResponse(100, "Company fetched successfully", companies);
            } else {
                return this.makeResponse(404, "Company not found");
            }
        } catch (error) {
            console.error("Error in getCompanyById:", error);
            return this.makeResponse(203, "Error fetching company");
        }
    }






    async getCompanyByDomain(domain: string) {
        try {
            const companies = await this.selectDataQuery("company", `domain = '${domain}'`);
            if (companies.length > 0) {
                return this.makeResponse(100, "Company fetched successfully", companies[0]);
            } else {
                return this.makeResponse(404, "Company not found");
            }
        } catch (error) {
            console.error("Error in getCompanyById:", error);
            return this.makeResponse(203, "Error fetching company");
        }
    }




    async getAllCompanies() {
        return await this.selectDataQuery("company");
    }


    async getVerifier(id: string) {
        const companyInfo = await this.getCompanyData(id)
        if (companyInfo.length == 0) {
            return this.makeResponse(203, "Error fetching company");
        }

        const docs = await this.DocumentsIVerifiy(id);
        const verifier_info = {
            company: companyInfo[0],
            documents: docs
        }
        return this.makeResponse(100, "success", verifier_info);
    }


    async Verifiers(status: string) {
        const rs: any = await this.callQuery(`select * from company c INNER JOIN verifiers v ON c.company_id = v.company_id where c.verifier_status='${status}'`);

        const vResponse: any = []
        for (let i = 0; i < rs.length; i++) {
            let cArray: any = rs[i]
            const compant_id = rs[i].company_id

            const v = await this.verifierDetails(compant_id)
            cArray.documents_to_verify = v
            vResponse.push(cArray);
        }
        return vResponse
    }



    async verifierDetails(c: string) {
        return await this.callQuery(`select * from verifiers v INNER JOIN document_type t ON v.doc_id=t.doc_code where company_id='${c}'`);
    }


    async getSingleConnection(id: any) {
        try {

            const companies = await this.selectDataQuery("connections", `connection_id = '${id}' `);

            const company_id_ret = companies[0]['company_a_id']
            const company_id_b = companies[0]['company_b_id']
            const documents = await this.CompanysharedDocuments(company_id_ret, company_id_b);

            return documents
        } catch (error) {
            console.error("Error in getCompanyById:", error);
            return this.makeResponse(203, "Error fetching company");
        }
    }

    async getCompanyLoadedConnectetionsnEW(data: any) {
        const company_id = data.company_id
        const companies = await this.callQuery(`select * from company where creator_company_id='${company_id}'`)
        return this.makeResponse(100, "success", companies);
    }
    async getCompanyLoadedConnectetions(data: any) {
        try {
            const company_id = data.company_id
            const companies = await this.selectDataQuery("connections", `company_a_id = '${company_id}' OR company_b_id = '${company_id}'`);

            const t = []
            for (let i = 0; i < companies.length; i++) {
                const company_id_ret = companies[i]['company_a_id']
                const company_id_b = companies[i]['company_b_id']
                let cInfo: any = companies[i]
                let connection_id = ""
                if (company_id_ret != company_id) {
                    connection_id = company_id_ret;
                } else {
                    connection_id = company_id_b;
                }
                const companyAcc = await this.getCompanyData(connection_id);
                const domain = companyAcc[0]['domain']

                const mainCompany: any = await this.callQuery(`select * from company where domain='${domain}' AND is_connection='no'`)
                let hasMasterFolder = false;
                if (mainCompany.length > 0) {
                    hasMasterFolder = true;
                }
                cInfo.has_master_folder = hasMasterFolder;
                if (companyAcc.length > 0) {
                    cInfo = {
                        ...cInfo,
                        ...companyAcc[0]
                    };


                    const documents = await this.CompanysharedDocuments(company_id, connection_id);
                    cInfo['documents'] = documents;
                    t.push(cInfo)
                }
            }
            return this.makeResponse(100, "success", t);

            // return t
        } catch (error) {
            console.error("Error in getCompanyById:", error);
            return this.makeResponse(203, "Error fetching company");
        }
    }




    async getConnections(data: any) {
        try {
            const company_id = data.company_id
            const companies = await this.selectDataQuery("connections", `company_a_id = '${company_id}' OR company_b_id = '${company_id}'`);

            const t = []
            for (let i = 0; i < companies.length; i++) {
                const company_id_ret = companies[i]['company_a_id']
                const company_id_b = companies[i]['company_b_id']
                let cInfo: any = companies[i]
                let connection_id = ""
                if (company_id_ret != company_id) {
                    connection_id = company_id_ret;
                } else {
                    connection_id = company_id_b;
                }

                const companyAcc = await this.getCompanyProfile(connection_id);
                cInfo = {
                    ...cInfo,
                    ...companyAcc[0]
                };


                const documents = await this.CompanysharedDocuments(company_id, connection_id);
                cInfo['documents'] = documents;
                t.push(cInfo)
            }
            return t
        } catch (error) {
            console.error("Error in getCompanyById:", error);
            return this.makeResponse(203, "Error fetching company");
        }
    }

    async notifications(data: any) {
        try {
            const company_id = data.company_id
            // const cInfo: any = await this.getCompanyById(company_id);
            const cInfo = await this.selectDataQuery("company", `company_id = '${company_id}'`);

            if (cInfo.length == 0) {
                return this.makeResponse(404, "no company");
            }

            const email = cInfo[0].contact_email
            const notifications = await this.callQuery(`select * from notifications where company_id = '${email}' order by id desc`);
            return this.makeResponse(100, "success", notifications);
        } catch (error) {
            console.log("ERROR====>", error)
            return this.makeResponse(203, "error fetching data");
        }
    }

    async requestSanctionCheck(data: any) {
        try {
            await this.beginTransaction();
            const { company_id, user_type, users, list_type, user_id } = data;
            const allowed_list_type = ["media", "sanction"];
            const allowed_user_type = ["directors", "shareholders"];

            if (!allowed_list_type.includes(list_type)) {
                return this.makeResponse(403, "List type must be either 'sanction' or 'media'");
            }

            if (!allowed_user_type.includes(user_type)) {
                return this.makeResponse(403, "User type must be either 'directors' or 'shareholders'");
            }

            let added = 0;

            for (const userId of users) {
                let userInfo: any = [];
                if (user_type === "directors") {
                    userInfo = await this.getDirector(company_id, userId);
                } else {
                    userInfo = await this.getShareHolder(company_id, userId);
                }

                if (userInfo.length > 0) {
                    const user = userInfo[0];
                    const fullName = user.full_name ? user.full_name.split(" ") : [];
                    const firstName = fullName[0] || "";
                    const lastName = fullName[1] || "";
                    const email = user.email || "";
                    const phone = user.phone_number || "";
                    const dob = user.dob || "";
                    // const country = user.country || "";
                    const country = "UGA";
                    const placeOfBirth = country;
                    const externalUserId = userId;

                    if (!firstName || !lastName || !email) {
                        await this.rollbackTransaction();
                        return this.makeResponse(400, `Invalid data for user ID ${userId}`);
                    }
                    const aml_id = userId

                    const insertData: any = {
                        aml_id: aml_id,
                        user_id: userId,
                        company_id: company_id,
                        user_type: user_type,
                        request_list_type: list_type,
                        sanction_status: 'pending',
                        request_by: user_id,
                    };
                    try {
                        await this.insertData('aml_sanction_requests', insertData);
                    } catch (error) {

                    }
                    try {
                        let id = ""
                        let pData: any = ""

                        pData = await sumsub.getApplicantByExternalId(aml_id)
                        if (pData.id) {
                            id = pData.id
                            console.log("requiredIdDocs", JSON.stringify(pData))
                        } else {
                            const pData = await sumsub.createApplicant(firstName, lastName, dob, aml_id, email, phone, country, placeOfBirth);
                            console.log('sumsubpost', pData);
                            const description = pData.description
                            const code = pData.code
                            if (pData.id) {
                                id = pData.id;
                            } else {
                                return this.makeResponse(203, description);
                            }
                        }

                        const updateData: any = {
                            applicant_id: id,
                            sanction_response: JSON.stringify(pData)
                        }
                        await this.updateData('aml_sanction_requests', `aml_id = '${aml_id}'`, updateData);
                        const amlcheck = await sumsub.checkAML(id)
                        const description = amlcheck.description
                        const code = amlcheck.code
                        if (code != 200) {
                            return this.makeResponse(203, description);
                        }
                        this.checkUserStatus(aml_id, id)

                    } catch (error) {
                        //await this.rollbackTransaction();
                        console.log("ERROR====>", error);
                        return this.makeResponse(203, "Error sending request");
                    }
                } else {
                    //await this.rollbackTransaction();
                    return this.makeResponse(404, `User with ID ${userId} not found`);
                }
            }

            await this.commitTransaction();
            return this.makeResponse(100, "Request sent successfully");
        } catch (error) {
            await this.rollbackTransaction();
            console.log("ERROR====>", error);
            return this.makeResponse(203, "Error sending request");
        }
    }
    async checkUserStatus(aml_id: string, id: string) {
        try {
            const getApplicantData = await sumsub.getApplicantData(id)
            console.log("amlcheck", getApplicantData)
            const reviewStatus = getApplicantData.review.reviewStatus || "pending"

            if (reviewStatus != "pending") {
                const reviewResult = getApplicantData.review.reviewResult?.reviewAnswer || "pending"
                const updateData2: any = {
                    santion_status: reviewStatus,
                    review_result: reviewResult,
                    applicant_data: JSON.stringify(getApplicantData)
                }
                await this.updateData('aml_sanction_requests', `aml_id = '${aml_id}'`, updateData2);
            }
        } catch (error) {
            await this.rollbackTransaction();
            console.log("ERROR====>", error);
            return this.makeResponse(203, "Error sending request");
        }
        return true
    }




    async getShareHolder(company_id: string, userId: string) {
        return await this.callQuery(`select * from company_share_holders where user_id='${userId}' AND company_id = '${company_id}'  `);
    }
    async getDirector(company_id: string, userId: string) {
        return await this.callQuery(`select * from company_directors where user_id='${userId}' AND company_id = '${company_id}'  `);
    }

    async getSanctionReport(company_id: any, list_type: string) {
        const res: any = await this.callQuery(`select * from aml_sanction_requests where company_id = '${company_id}' AND  request_list_type='${list_type}' `);

        let rsp: any = []
        for (let i = 0; i < res.length; i++) {
            const userId = res[i]['user_id']
            const company_id = res[i]['company_id']
            const user_type = res[i]['user_type']
            let userInfo: any = []
            if (user_type == "directors") {
                userInfo = await this.getDirector(company_id, userId);
            } else {
                userInfo = await this.getShareHolder(company_id, userId);
            }

            res[i]['user'] = userInfo
        }

        return res;

    }





    async requestKYBCheck() {
        const documents = await this.selectDataQuery(`company`, `kyb_status='pendingVerification' `)
        console.log("PENDING KYB", documents.length)
        for (let i = 0; i < documents.length; i++) {
            const applicant_id = documents[i].sumsub_id
            const company_id = documents[i].company_id
            const company_name = documents[i].company_name
            console.log('SENDING_KYB', company_name, applicant_id, company_id)
            const requestCheck: any = await sumsub.requestCheck(applicant_id);
            console.log('BUSINESS_5', requestCheck)
            const kybUpdate: any = {
                kyb_status: 'submitted',
            };
            await this.updateData('company', `company_id = '${company_id}'`, kybUpdate);
        }
        return true;
    }


    async getUserKYCStatus() {
        await this.checkKYC(`company_directors`)
        await this.checkKYC(`company_share_holders`)
    }

    async checkKYC(db_name: string) {

        const documents = await this.selectDataQuery(db_name, `kyc_status='requested' `)
        console.log("USER_KYB", db_name, documents.length)
        for (let i = 0; i < documents.length; i++) {
            const user_id = documents[i].user_id

            const companyInfo = await sumsub.getApplicantByExternalId(user_id)
            const applicant_id = companyInfo.id
            const applicantInfo: any = await sumsub.getApplicantStatus(applicant_id);
            console.log('SENT_KYB_RESPONSE', applicantInfo)
            const reviewStatus = applicantInfo.reviewStatus
            const code = applicantInfo.code

            if (reviewStatus == "completed") {
                this.saveReview(user_id, applicantInfo)
                const reviewAnswer = applicantInfo.reviewResult.reviewAnswer

                if (reviewAnswer == "GREEN") {

                    const getApplicantData = await sumsub.getApplicantDocumentMetadata(applicant_id)
                    console.log('APPLICANT_INFO', JSON.stringify(getApplicantData))


                    const kybUpdate: any = {
                        kyc_status: 'verified',
                    };
                    await this.updateData(db_name, `user_id = '${user_id}'`, kybUpdate);
                } else if (reviewAnswer == "RED") {
                    const kybUpdate: any = {
                        kyc_status: 'rejected',
                    };
                    await this.updateData(db_name, `user_id = '${user_id}'`, kybUpdate);
                }
            }
        }
        return true;
    }


    async getApplicantKYBStatus() {
        const documents = await this.selectDataQuery(`company`, `kyb_status='submitted' `)
        console.log("PENDING KYB", documents.length)
        for (let i = 0; i < documents.length; i++) {
            const applicant_id = documents[i].sumsub_id
            const company_id = documents[i].company_id
            const company_name = documents[i].company_name
            const applicantInfo: any = await sumsub.getApplicantStatus(applicant_id);
            console.log('SENT_KYB_RESPONSE', applicantInfo)
            const reviewStatus = applicantInfo.reviewStatus
            const code = applicantInfo.code

            if (reviewStatus == "completed") {
                this.saveReview(company_id, applicantInfo)
                const reviewAnswer = applicantInfo.reviewResult.reviewAnswer

                if (reviewAnswer == "GREEN") {
                    const kybUpdate: any = {
                        kyb_status: 'verified',
                    };
                    await this.updateData('company', `company_id = '${company_id}'`, kybUpdate);
                } else if (reviewAnswer == "RED") {
                    const kybUpdate: any = {
                        kyb_status: 'rejected',
                    };
                    await this.updateData('company', `company_id = '${company_id}'`, kybUpdate);
                }
            }
        }
        return true;
    }


    async saveReview(companyId: string, data: any) {
        try {
            const newReview = {
                reviewId: data.reviewId,
                company_id: companyId,
                clientComment: data.reviewResult.clientComment || "",
                review_result: data.reviewResult.reviewAnswer || "",
                review_log: JSON.stringify(data.reviewResult)
            };
            await this.insertData('company_kyb_results', newReview);
        } catch (error) {
            console.log("INSERT_KYB", error)
        }
        return true;
    }





    async businessVerification(data: any) {
        const { company_id } = data

        const documentsTypes = await this.selectDataQuery(`document_type`, `is_default='yes' `)
        let required_docs = []
        let uploadDocs = []
        for (let i = 0; i < documentsTypes.length; i++) {
            const doc_code = documentsTypes[i].doc_code
            const doc_name = documentsTypes[i].doc_type
            const checkDocument: any = await this.callQuery(`select * from documents d inner join document_type t ON d.doc_type=t.doc_code where owner_id='${company_id}' AND d.doc_type='${doc_code}' `)
            if (checkDocument.length == 0) {
                required_docs.push(doc_name)
            } else {
                uploadDocs.push(checkDocument[0])
            }
        }


        if (required_docs.length > 0) {

            return this.makeResponse(404, "Please upload these documents, " + JSON.stringify(required_docs));
            return this.makeResponse(404, "Please upload all the required document before requesting verification, go under documents section to see the required documents.");
        }
        let date_of_incorporation, register_number, entity_type = ""

        const certInfo: any = await this.customeInfo(company_id, "1000")
        if (certInfo.length > 0) {
            date_of_incorporation = certInfo[0]['date_of_incorporation'] || ""
            entity_type = certInfo[0]['entity_type'] || ""
            register_number = certInfo[0]['registration_number'] || ""

        }

        const sender = await this.getCompanyData(company_id)
        const senderEmail = sender[0].contact_email
        const company_name = sender[0].company_name
        const country_code = sender[0].country_code
        const country = sender[0].country
        const domain = sender[0].domain

        let applicant_id = sender[0].sumsub_id
        const extId = company_id

        const companyInfo = await sumsub.getApplicantByExternalId(company_id)
        if (companyInfo.id) {
            const requiredIdDocs = companyInfo.requiredIdDocs
            applicant_id = companyInfo.id
            console.log("requiredIdDocs", JSON.stringify(requiredIdDocs.docSets))
        } else {
            console.log("companyInfoMationsnsns", companyInfo)
            const pData: any = await sumsub.createCompanyApplicant(company_name, extId, senderEmail, "256", "UG");
            applicant_id = pData.id
        }

        const docUpdate: any = {
            sumsub_id: applicant_id,
        };
        await this.updateData('company', `company_id = '${company_id}'`, docUpdate);



        const docCountry = "UGA"
        const companyiNF = {
            companyName: company_name,
            registrationNumber: register_number,
            country: docCountry,
            website: domain,
            noUBOs: "",

        }
        const updateData = await sumsub.updateCompanyInfo(applicant_id, companyiNF);
        console.log('BUSINESS_3', updateData)

        for (let i = 0; i < uploadDocs.length; i++) {

            const docurl = uploadDocs[i].doc_url
            const doc_sm_code = uploadDocs[i].doc_sm_code
            console.log('BUSINESS_3.1', docurl, applicant_id)

            //const addDocumentConfig = sumsub.addDocument(applicant_id); 
            const addDocumentConfig = await sumsub.addS3Document(applicant_id, docurl, docCountry, doc_sm_code);

            // Replace 'applicantId' with a valid ID
            const addDoc = await sumsub.executeRequest(addDocumentConfig);
            // const addDoc = await sumsub.addDocument(applicant_id);
            console.log('BUSINESS_4', addDoc)
        }


        const kybUpdate: any = {
            kyb_status: 'pendingKYBPayment',
        };
        await this.updateData('company', `company_id = '${company_id}'`, kybUpdate);
        const docFees = await this.selectDataQuery(`company_kyb_fees`, `(country_id='${country_code}' OR country_id=0) `)
        let paymentInfo: any = "";
        const requestId = "KYB" + this.getRandomString()

        if (docFees.length > 0) {
            const debitSum = docFees[0].amount
            const currency = docFees[0].currency
            const conAmount = docFees[0].amount
            // const conAmount: any = await this.convertUsdToCurrency(debitSum, currency);
            const formattedConAmount = parseFloat(conAmount).toFixed(2);
            const formattedDebitSum = parseFloat(debitSum).toFixed(2);
            const paymentItems = { amount: formattedConAmount, currency, applicant_id };
            await this.saveVerificationObjet(requestId, company_id)
            const tx_hash = await this.createPendingTransaction(company_id, applicant_id, "mobile", formattedDebitSum, formattedConAmount, currency, "KYB", requestId);
            paymentInfo = tx_hash.data
        }
        return this.makeResponse(100, `Request sent, please make payment to contine`, paymentInfo);

    }



    async requestVerificationCheck(data: any) {
        const { entity_id, user_type, company_id } = data
        try {

            let userInfo: any = []
            let table_name = "company_share_holders"


            if (user_type === "shareholder") {
                userInfo = await this.getShareHolder(company_id, entity_id);
                const entity_type = userInfo[0].entity_type || ""
                if (entity_type == "company") {
                    return this.makeResponse(404, "KYC verification is only available for individual share holders at the moment");
                }
            } else {
                table_name = "company_directors"
                userInfo = await this.getDirector(company_id, entity_id);
            }

            const sender = await this.getCompanyData(company_id)
            const senderEmail = sender[0].contact_email
            const company_name = sender[0].company_name

            if (userInfo.length == 0) {
                return this.makeResponse(404, "user not found");
            }
            const documents = await this.selectDataQuery(`documents`, `owner_id='${entity_id}' `)
            if (documents.length == 0) {
                return this.makeResponse(404, "Please upload ID documents before requesting for KYC check");
            }
            console.log(`KYB_INFO`, userInfo[0])

            const email = userInfo[0].email || "";
            const fullName = (userInfo[0].full_name).split(" ")

            const first_name = fullName[0].full_name
            const last_name = fullName[1].full_name || ""

            const kyc_status = userInfo[0].kyc_status
            const phone = userInfo[0].phone
            if (kyc_status == 'approved') {
                return this.makeResponse(100, "User KYC is already approved");
            }
            const appInfo = await sumsub.getApplicantByExternalId(entity_id)
            if (appInfo.id) {
                //const getApplicantData = await sumsub.getApplicantDocumentMetadata(appInfo.id)
                //console.log('APPLICANT_INFO', JSON.stringify(getApplicantData))

                const pData = await sumsub.updateApplicantInfo(appInfo.id, first_name, last_name, "", entity_id, email, phone, "UGA", "KAMPALA");
                console.log("APPLICANT_CREATION_PATH", pData)
                // reviewStatus
                if (kyc_status == 'requested') {
                    return this.makeResponse(203, "User KYC is already requested");
                }

            } else {
                const pData = await sumsub.createApplicant(first_name, last_name, "", entity_id, email, phone, "UGA", "KAMPALA");
                console.log("APPLICANT_CREATION", pData)
            }

            const rsp = await sumsub.generateLink(entity_id)
            console.log("sanctionIssue", rsp)
            const link = rsp.url
            if (link) {
                this.sendEmail("VERIFICATION_LINK", email, company_name, link);
                const docUpdate: any = {
                    kyc_url: link,
                    kyc_status: 'requested'
                };
                await this.updateData(table_name, `user_id = '${entity_id}'`, docUpdate);
                return this.makeResponse(100, "succes", rsp);
            } else {
                return this.makeResponse(203, "failed", rsp.description);


            }
        } catch (error) {
            console.log(`KYB_ERROR`, error)
            return this.makeResponse(203, "Failed");

        }
    }
    async generateBusinessReport(data: any) {
        try {
            const { company_id } = data;
            console.log(data);

            // Fetching company profile
            const companyInfo = await this.selectDataQuery("company", `company_id='${company_id}'`);
            if (companyInfo.length === 0) {
                return this.makeResponse(404, "company not found", []);
            }

            const verificationData: any = await this.callQuery(`select * from company_kyb_results where company_id='${company_id}' order by id desc LIMIT 1`)
            if (verificationData.length == 0) {
                return this.makeResponse(203, "Failed, please request for business verification before generating a report");
            }


            // Fetching shareholders, directors, and secretary
            const shares = await this.selectDataQuery("company_share_holders", `company_id='${company_id}'`);
            const secretary = await this.selectDataQuery("company_directors", `company_id='${company_id}' AND role='secretary'`);
            const directors = await this.selectDataQuery("company_directors", `company_id='${company_id}' AND role='director'`);

            // Incorporation data
            const incoporation_doc_id = "1000";
            const share_reg = "1001";
            const proof = "1005";

            let date_of_incorporation = "";
            let entity_type = "";
            let address_details = "";

            let register_number = "";
            let share_capital = "";

            // Fetching incorporation details
            const certInfo: any = await this.customeInfo(company_id, incoporation_doc_id);
            if (certInfo.length > 0) {
                date_of_incorporation = certInfo[0]['date_of_incorporation'] || "";
                entity_type = certInfo[0]['entity_type'] || "";
                register_number = certInfo[0]['registration_number'] || "";
            }

            // Fetching share capital details
            const share_regInfo: any = await this.customeInfo(company_id, share_reg);
            if (share_regInfo.length > 0) {
                share_capital = share_regInfo[0]['share_capital'] || "";
            }

            // Fetching address details
            const proofInfo: any = await this.customeInfo(company_id, proof);
            if (proofInfo.length > 0) {
                address_details = proofInfo[0]['address_details'] || "";
            }

            const company = companyInfo[0];

            // Prepare directors and shareholders objects for PDF generation
            const directoObj: any = [];
            const shareHolder: any = [];
            directors.forEach(element => {
                const obj = { name: element.full_name,kyc_status: element.kyc_status, nin: element.nin || 'N/A', dob: element.dob || 'N/A' };
                directoObj.push(obj);
            });

            shares.forEach(element => {
                const obj = { name: element.full_name, kyc_status: element.kyc_status,shareholding: element.shares };
                shareHolder.push(obj);
            });

            // Preparing the data structure for PDF generation


            const review_result = verificationData[0].review_result
            const clientComment = verificationData[0].clientComment

            const companyInfoTransfer = {
                companyName: company.company_name,
                registrationNumber: register_number,
                address: company.country || 'UGANDA',
                TIN: company.tin || '12345678', // Replace with actual TIN from database
                screeningResult: review_result,
                clientComment: clientComment,
                directors: directoObj,
                shareholders: shareHolder,
                beneficialOwners: [],
                companyId: company_id,
                businessVerification: verificationData[0]
            };

            // Generate the PDF report
            const pdfUtility = new PDFUtility();
            const response = await pdfUtility.GenerateCompanyScreeningReport(companyInfoTransfer);
            console.log('PDF Report URL:', response);

            return this.makeResponse(100, "success", { url: response });

        } catch (error) {
            console.error("Error in generateBusinessReport:", error);
            return this.makeResponse(203, "Error generating business report");
        }
    }

    async createFolder(folder_name: string, company_id: string) {
        const folder_id = "f" + this.getRandomString()

        try {
            const folder_merge_id = folder_name+company_id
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


}

export default User;
