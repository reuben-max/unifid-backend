import express, { Request, Response } from 'express';
import Admin from '../models/admin';
import { JWTMiddleware } from '../helpers/jwt.admin.middleware';

const router = express.Router();
const adminService = new Admin();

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

router.get('/users', applyJWTConditionally, users);
router.get('/companyProfile/:id', applyJWTConditionally, companyProfile);
router.get('/companies', applyJWTConditionally, companies);
router.get('/VerificationRequests', applyJWTConditionally, VerificationRequests);
router.get('/Transactions', applyJWTConditionally, Transactions);
router.get('/CompanyWallets', applyJWTConditionally, CompanyWallets);
router.get('/fees', applyJWTConditionally, fees);
router.get('/customeFields/:id', applyJWTConditionally, customeFields);
router.post('/createDocumentType', applyJWTConditionally, createDocumentType);
router.post('/deleteDocType', applyJWTConditionally, deleteDocType);
router.post('/editDocumentType', applyJWTConditionally, editDocumentType);
router.post('/createFee', applyJWTConditionally, createFee);
router.post('/editFee', applyJWTConditionally, editFee);
router.post('/deleteFee', applyJWTConditionally, deleteFee);

router.post('/addCustomeFields', applyJWTConditionally, addCustomeFields);
router.post('/editCustomeFields', applyJWTConditionally, editCustomeFields);
router.post('/adminLogin', adminLogin);
router.post('/addAdminUser', applyJWTConditionally, addAdminUser);
router.post('/editAdminUser', applyJWTConditionally, editAdminUser);
router.get('/systemUsers', applyJWTConditionally, SystemUsers);
router.post('/approveVerifier', applyJWTConditionally, approveVerifier);
router.get('/notificationTemplates', applyJWTConditionally, notifications);
router.get('/notificationsQualifiers', applyJWTConditionally, notificationsQualifiers);
router.post('/updateNotification', applyJWTConditionally, updateNotification);
router.get('/stats', applyJWTConditionally, GetStats);
router.post('/resetPassword', applyJWTConditionally, resetPassword);

router.get('/shareHistory', applyJWTConditionally, shareHistory);

async function shareHistory(req: Request, res: Response) {
    try {
        const result = await adminService.shareHistory(req.body);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error updating user', error });
    }
}

async function updateNotification(req: Request, res: Response) {
    try {
        const result = await adminService.updateNotification(req.body);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error updating user', error });
    }
}



async function notificationsQualifiers(req: Request, res: Response) {
    try {
        const result = await adminService.notificationsQualifiers();
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error updating user', error });
    }
}

async function notifications(req: Request, res: Response) {
    try {
        const result = await adminService.NotificationTempates();
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error updating user', error });
    }
}

async function GetStats(req: Request, res: Response) {
    try {
        const result = await adminService.GetStats();
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error updating user', error });
    }
}

async function approveVerifier(req: Request, res: Response) {
    try {
        const result = await adminService.approveVerifier(req.body);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error updating user', error });
    }
}
async function SystemUsers(req: Request, res: Response) {
    try {
        const result = await adminService.SystemUsers();
        res.status(200).send(result);
    } catch (error) {
        res.status(500).send({ message: 'Error fetching companies', error });
    }
}



async function resetPassword(req: Request, res: Response) {
    try {
        const result = await adminService.resetPassword(req.body);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error fetching companies', error });
    }
}
async function adminLogin(req: Request, res: Response) {
    try {
        const result = await adminService.login(req.body);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error fetching companies', error });
    }
}

async function addAdminUser(req: Request, res: Response) {
    try {
        const result = await adminService.addUser(req.body);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error fetching companies', error });
    }
}

async function editAdminUser(req: Request, res: Response) {
    try {
        const result = await adminService.updateUser(req.body);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error fetching companies', error });
    }
}

async function users(req: Request, res: Response) {
    try {
        const status:any = req.query.status || "active"
        const result = await adminService.users(status);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error fetching users', error });
    }
}
async function companyProfile(req: Request, res: Response) {
    try {
        const id = req.params.id;
        const result = await adminService.companydetails(id);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error fetching users', error });
    }
}


async function companies(req: Request, res: Response) {
    try {
        const result = await adminService.companies();
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error fetching companies', error });
    }
}

async function VerificationRequests(req: Request, res: Response) {
    try {
        const result = await adminService.VerificationRequests();
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error fetching verification requests', error });
    }
}

async function Transactions(req: Request, res: Response) {
    try {
        const result = await adminService.Transactions();
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error fetching transactions', error });
    }
}

async function CompanyWallets(req: Request, res: Response) {
    try {
        const result = await adminService.CompanyWallets();
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error fetching company wallets', error });
    }
}

async function fees(req: Request, res: Response) {
    try {
        const result = await adminService.fees();
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error fetching fees', error });
    }
}

async function customeFields(req: Request, res: Response) {
    try {
        const result = await adminService.getCustomeFields(req.params.id);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error fetching custom fields', error });
    }
}

async function createDocumentType(req: Request, res: Response) {
    try {
        const result = await adminService.createDocumentType(req.body);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error creating document type', error });
    }
}

async function deleteDocType(req: Request, res: Response) {
    try {
        const result = await adminService.deleteDocumentType(req.body);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error deleting document type', error });
    }
}

async function editDocumentType(req: Request, res: Response) {
    try {
        const result = await adminService.editDocumentType(req.body);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error editing document type', error });
    }
}

async function createFee(req: Request, res: Response) {
    try {
        const result = await adminService.createFee(req.body);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error creating fee', error });
    }
}

async function editFee(req: Request, res: Response) {
    try {
        const result = await adminService.editFee(req.body);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error editing fee', error });
    }
}
async function deleteFee(req: Request, res: Response) {
    try {
        const result = await adminService.deleteFee(req.body);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error editing fee', error });
    }
}



async function addCustomeFields(req: Request, res: Response) {
    try {
        const result = await adminService.addCustomeFields(req.body);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error adding custom fields', error });
    }
}

async function editCustomeFields(req: Request, res: Response) {
    try {
        const result = await adminService.editCustomeFields(req.body);
        res.status(200).json(result);
    } catch (error) {
        res.status(500).json({ message: 'Error editing custom fields', error });
    }
}

export default router;
