import express, { Request, Response } from 'express';
import User from '../models/user.model';
import { JWTMiddleware } from '../helpers/jwt.middleware';

const router = express.Router();
const userService = new User();

const applyJWTConditionally = (req: Request, res: Response, next: any) => {
    const exemptedRoutes = ["login"];
    if (!exemptedRoutes.some(route => req.path.includes(route))) {
        console.log("NonexemptedRoute==>", req.path);
        JWTMiddleware.verifyToken(req, res, next);
    } else {
        console.log("exemptedRoute==>", req.path);
        next();
    }
};

router.post('/login', login);
router.get('/all', getAllUsers);
router.get('/getuser/:id', getUserById);
router.post('/createUser', createUser);


router.get('/countries', countries);

router.post('/resetPassword', resetPassword);
router.post('/resetPasswordRequest', resetPasswordRequest);
router.post('/changePassword', applyJWTConditionally, changePassword);

router.post('/addUserToCompany', addUserToCompany);
router.post('/addShareHolder', addShareHolder);

router.get('/getShareHolders/:id', getShareHolders);
router.get('/getDirectors/:id', getDirectors);
router.post('/update', applyJWTConditionally, updateUser);
router.post('/removeStaffUser', applyJWTConditionally, removeTeamMember);

//add directos
//add share holders
router.post('/addDirector', applyJWTConditionally, addDirector);

router.post('/editDirector', applyJWTConditionally, editDirector);
router.post('/editShareHolder', applyJWTConditionally, editShareHolder);
router.post('/deleteShareHolder', applyJWTConditionally, deleteShareHolder);
router.post('/deleteDirector', applyJWTConditionally, deleteDirector);
router.post('/validateOTP', validateOTP);
router.post('/verifyCode', verifyCode);
router.post('/resendOTP', resendOTP);
router.post('/getOTP', getOTP);
router.post('/validatDirectorOTP', validatDirectorOTP);
router.post('/applyToBeVerifier', applyJWTConditionally, applyToBeVerifier);
router.post('/AddDocumentToVerify', applyJWTConditionally, AddDocumentToVerify);
router.post('/deleteDocumentFromVerification', applyJWTConditionally, deleteDocumentFromVerification);
router.get('/DocumentsIVerifiy', applyJWTConditionally, DocumentsIVerifiy);
router.get('/getProfile', applyJWTConditionally, getProfile);
router.get('/getConnections', applyJWTConditionally, getConnections);
router.get('/getCompanyLoadedConnections', applyJWTConditionally, getCompanyLoadedConnections);
router.get('/getSingleConnection/:id', applyJWTConditionally, getSingleConnection);
router.get('/delete/:id', deleteUser);
router.post('/addCompany', applyJWTConditionally, addCompany);
router.post('/addConnection', applyJWTConditionally, addConnection);
router.post('/switchCompany', applyJWTConditionally, switchCompany);
router.post('/updateCompany', applyJWTConditionally, updateCompany);
router.get('/deleteCompany/:id', applyJWTConditionally, deleteCompany);
router.get('/getCompanyById/:id', applyJWTConditionally, getCompanyById);
router.get('/getCompanyByDomain/:id', applyJWTConditionally, getCompanyByDomain);
router.get('/getCompanyByOwnerId/:id', applyJWTConditionally, getCompanyByOwnerId);
router.get('/getCompanyByStaff/:id', getCompanyByStaff);
router.get('/admin/getAllCompanies', getAllCompanies);
router.get('/admin/getVerifierInfo/:id', applyJWTConditionally, getVerifier);
router.get('/admin/verifiers', applyJWTConditionally, verifiers);
router.get('/admin/pendingVerifiers', applyJWTConditionally, pendingVerifiers);
router.get('/notifications', applyJWTConditionally, notifications);
router.get('/approveAction/:id', approveAction);
router.post('/requestMerge', applyJWTConditionally, requestMerge);
router.get('/getMergeRequests', applyJWTConditionally, getMergeRequests);
router.post('/approveMerge', applyJWTConditionally, approveMerge);
//start of the sactions module
router.post('/requestSanctionCheck', applyJWTConditionally, requestSanctionCheck);
router.get('/getSanctionReport/:type', applyJWTConditionally, getSanctionReport);
router.post('/requestVerificationCheck', applyJWTConditionally, requestVerificationCheck);
router.post('/businessVerification', applyJWTConditionally, businessVerification);
router.post('/businessVerificationReport', applyJWTConditionally, businessVerificationReport);



async function getOTP(req: Request, res: Response) {
    try {
        const result = await userService.SendOTP(req.body);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error fetching data', error });
    }
}

async function validatDirectorOTP(req: Request, res: Response) {
    try {
        const result = await userService.validatDirectorOTP(req.body);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error fetching data', error });
    }
}
async function businessVerificationReport(req: Request, res: Response) {
    try {
        const result = await userService.generateBusinessReport(req.body);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error fetching data', error });
    }
}

async function businessVerification(req: Request, res: Response) {
    try {
        const result = await userService.businessVerification(req.body);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error fetching data', error });
    }
}


async function requestVerificationCheck(req: Request, res: Response) {
    try {
        const result = await userService.requestVerificationCheck(req.body);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error fetching data', error });
    }
}

async function getSanctionReport(req: Request, res: Response) {
    try {
        const result = await userService.getSanctionReport(req.body.company_id, req.params.type);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error fetching data', error });
    }
}

async function requestSanctionCheck(req: Request, res: Response) {
    try {
        const result = await userService.requestSanctionCheck(req.body);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error fetching data', error });
    }
}


async function requestMerge(req: Request, res: Response) {
    try {
        const result = await userService.requestMerge(req.body);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error fetching data', error });
    }
}

async function getMergeRequests(req: Request, res: Response) {
    try {
        const result = await userService.getMergeRequests(req.body);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error fetching data', error });
    }
}


async function approveMerge(req: Request, res: Response) {
    try {
        const result = await userService.approveMerge(req.body);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error fetching data', error });
    }
}

async function approveAction(req: Request, res: Response) {
    try {
        const result = await userService.approveAction(req.params.id);
        const url: any = process.env.SITE_URL
        res.redirect(301, url);
    } catch (error) {
        res.status(500).json({ message: 'Error fetching data', error });
    }
}


async function notifications(req: Request, res: Response) {
    try {
        const result = await userService.notifications(req.body);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error fetching data', error });
    }
}





async function countries(req: Request, res: Response) {
    try {
        const result = await userService.countries();
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error fetching companies', error });
    }
}

async function getUserById(req: Request, res: Response) {
    try {
        const id = req.params.id;
        const result = await userService.getUserById(id);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error fetching user', error });
    }
}

async function validateOTP(req: Request, res: Response) {
    try {
        const result = await userService.validateOTP(req.body);
        res.status(201).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error creating user', error });
    }
}
async function verifyCode(req: Request, res: Response) {
    try {
        const result = await userService.verifyCode(req.body);
        res.status(201).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error creating user', error });
    }
}

async function editDirector(req: Request, res: Response) {
    try {
        const result = await userService.editDirector(req.body);
        res.status(201).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error creating user', error });
    }
}
async function deleteShareHolder(req: Request, res: Response) {
    try {
        const result = await userService.deleteShareHolder(req.body);
        res.status(201).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error creating user', error });
    }
}
async function deleteDirector(req: Request, res: Response) {
    try {
        const result = await userService.deleteDirector(req.body);
        res.status(201).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error creating user', error });
    }
}
async function editShareHolder(req: Request, res: Response) {
    try {
        const result = await userService.editShareHolder(req.body);
        res.status(201).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error creating user', error });
    }
}

async function resendOTP(req: Request, res: Response) {
    try {
        const result = await userService.resendOTP(req.body);
        res.status(201).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error creating user', error });
    }
}


async function addDirector(req: Request, res: Response) {
    try {
        const result = await userService.addDirector(req.body);
        res.status(201).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error creating user', error });
    }
}

async function addShareHolder(req: Request, res: Response) {
    try {
        const result = await userService.addShareHolder(req.body);
        res.status(201).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error creating user', error });
    }
}


async function getDirectors(req: Request, res: Response) {
    try {
        const result = await userService.getDirectors(req.params.id);
        res.status(201).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error creating user', error });
    }
}

async function getShareHolders(req: Request, res: Response) {
    try {

        const result = await userService.getShareHolders(req.params.id);
        res.status(201).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error creating user', error });
    }
}


async function addUserToCompany(req: Request, res: Response) {
    try {
        const result = await userService.addUserToCompany(req.body);
        res.status(201).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error creating user', error });
    }
}

async function createUser(req: Request, res: Response) {
    try {
        const result = await userService.addUser(req.body);
        res.status(201).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error creating user', error });
    }
}

async function getAllUsers(req: Request, res: Response) {
    try {
        const result = await userService.getAllUsers();
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error processing request', error });
    }
}
async function changePassword(req: Request, res: Response) {
    try {
        const result = await userService.changePassword(req.body);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error processing request', error });
    }
}


async function resetPasswordRequest(req: Request, res: Response) {
    try {
        const result = await userService.resetPasswordRequest(req.body);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error fetching user', error });
    }
}

async function resetPassword(req: Request, res: Response) {
    try {
        const result = await userService.resetPassword(req.body);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error fetching user', error });
    }
}

async function updateUser(req: Request, res: Response) {
    try {
        const result = await userService.updateUser(req.body);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error updating user', error });
    }
}

async function applyToBeVerifier(req: Request, res: Response) {
    try {
        const result = await userService.applyToBeVerifier(req.body);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error updating user', error });
    }
}
async function getProfile(req: Request, res: Response) {
    try {
        const result = await userService.getProfile(req.body);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error updating user', error });
    }
}
async function getConnections(req: Request, res: Response) {
    try {
        const result = await userService.getConnections(req.body);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error updating user', error });
    }

}

async function getCompanyLoadedConnections(req: Request, res: Response) {
    try {
        const result = await userService.getCompanyLoadedConnectetions(req.body);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error updating user', error });
    }

}



async function getSingleConnection(req: Request, res: Response) {
    try {
        const result = await userService.getSingleConnection(req.params.id);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error updating user', error });
    }

}




async function removeTeamMember(req: Request, res: Response) {
    try {
        const result = await userService.removeTeamMember(req.body);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error deleting user', error });
    }
}


async function deleteUser(req: Request, res: Response) {
    try {
        const id = req.params.id;
        const result = await userService.deleteUser(id);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error deleting user', error });
    }
}

async function login(req: Request, res: Response) {
    try {
        const result = await userService.login(req.body);
        res.status(201).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error logging in', error });
    }
}

async function addCompany(req: Request, res: Response) {
    try {
        const result = await userService.addCompany(req.body);
        res.status(201).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error adding company', error });
    }
}


async function switchCompany(req: Request, res: Response) {
    try {
        const result = await userService.switchCompany(req.body);
        res.status(201).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error adding company', error });
    }
}


async function addConnection(req: Request, res: Response) {
    try {
        const result = await userService.addCompanyConnection(req.body);
        res.status(201).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error adding company', error });
    }
}



async function updateCompany(req: Request, res: Response) {
    try {
        const result = await userService.updateCompany(req.body);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error updating company', error });
    }
}

async function deleteCompany(req: Request, res: Response) {
    try {
        const id = req.params.id;
        const result = await userService.deleteCompany(id);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error deleting company', error });
    }
}
async function getCompanyById(req: Request, res: Response) {
    try {
        const id = req.params.id;
        const result = await userService.getCompanyById(id);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error fetching company', error });
    }
}

async function getCompanyByDomain(req: Request, res: Response) {
    try {
        const id = req.params.id;
        const result = await userService.getCompanyByDomain(id);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error fetching company', error });
    }
}



async function getCompanyByOwnerId(req: Request, res: Response) {
    try {
        const id = req.params.id;
        const result = await userService.getCompanyByOwnerId(id);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error fetching company', error });
    }
}


async function getCompanyByStaff(req: Request, res: Response) {
    try {
        const id = req.params.id;
        const result = await userService.getCompanyByStaff(id);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error fetching company', error });
    }
}




async function getAllCompanies(req: Request, res: Response) {
    try {
        const result = await userService.getAllCompanies();
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error fetching companies', error });
    }
}
async function verifiers(req: Request, res: Response) {
    try {
        const result = await userService.Verifiers("approved");
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error fetching companies', error });
    }

}

async function getVerifier(req: Request, res: Response) {
    try {
        const id = req.params.id
        const result = await userService.getVerifier(id);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error fetching companies', error });
    }
}

async function pendingVerifiers(req: Request, res: Response) {
    try {
        const result = await userService.Verifiers("pending");
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error fetching companies', error });
    }
}

async function AddDocumentToVerify(req: Request, res: Response) {
    try {
        const result = await userService.AddDocumentToVerify(req.body);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error', error });
    }
}

async function deleteDocumentFromVerification(req: Request, res: Response) {
    try {
        const result = await userService.deleteDocumentFromVerification(req.body);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error', error });
    }
}

async function DocumentsIVerifiy(req: Request, res: Response) {
    try {
        const result = await userService.DocumentsIVerifiy(req.body.company_id);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error', error });
    }
}





export default router;
