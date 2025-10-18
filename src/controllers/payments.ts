import express, { Request, Response } from 'express';
import payments from '../models/payments';
import { JWTMiddleware } from '../helpers/jwt.middleware';
import Model from '../helpers/model';
import AWS from 'aws-sdk';
import expressFileUpload from 'express-fileupload';
 

const router = express.Router();
const paymentsService = new payments();

const applyJWTConditionally = (req: Request, res: Response, next: any) => {
  const exemptedRoutes = ["login"]; // Add any exempted routes here
  if (!exemptedRoutes.includes(req.path.split('/')[1])) {
    JWTMiddleware.verifyToken(req, res, next); // Apply JWT verification
  } else {
    next();
  }
};

router.post('/addPaymentMethod', applyJWTConditionally,  addPaymentMethod);
router.get('/getPaymentMethods', applyJWTConditionally,  getPaymentMethods);
router.get('/getPaymentTypes', applyJWTConditionally,  getPaymentTypes);
router.get('/getTransactions', applyJWTConditionally,  getTransactions);
router.get('/getWallet:/id', applyJWTConditionally,  getbalance);
router.get('/companyWallets', applyJWTConditionally,  companyWallets);
router.get('/currencies', applyJWTConditionally,  currencies);

router.post('/withdraw_request', applyJWTConditionally,  withdrawRequest);
router.post('/requestWallet', applyJWTConditionally,  requestWallet);
router.post('/deletePaymentMethod', applyJWTConditionally,  deletePaymentMethod);

router.post('/webhook',  webhook);



async function deletePaymentMethod(req: Request, res: Response) {
  try {
    const result = await paymentsService.deletePaymentMethod(req.body);
    res.status(200).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error updating document', error });
  }
}

async function currencies(req: Request, res: Response) {
  try {
    const result = await paymentsService.currencies();
    res.status(200).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error updating document', error });
  }
}


async function requestWallet(req: Request, res: Response) {
  try {
    const result = await paymentsService.requestWallet(req.body);
    res.status(200).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error updating document', error });
  }
}


async function withdrawRequest(req: Request, res: Response) {
  try {
    const result = await paymentsService.withdrawRequest(req.body);
    res.status(200).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error updating document', error });
  }
}

async function companyWallets(req: Request, res: Response) {
  try {
    const result = await paymentsService.companyWallets(req.body.company_id);
    res.status(200).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error updating document', error });
  }
}

async function getbalance(req: Request, res: Response) {
  try {
    const result = await paymentsService.getWallet(req.params.id);
    res.status(200).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error updating document', error });
  }
}



async function webhook(req: Request, res: Response) {
  try {
    const result = await paymentsService.webhook(req.body);
    res.status(200).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error updating document', error });
  }
}


async function addPaymentMethod(req: Request, res: Response) {
  try {
    const result = await paymentsService.addPaymentMethod(req.body);
    res.status(200).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error updating document', error });
  }
}


async function getPaymentMethods(req: Request, res: Response) {
  try {
    const result = await paymentsService.getPaymentMethods(req.body);
    res.status(200).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error deleting document', error });
  }
}
async function getPaymentTypes(req: Request, res: Response) {
  try {
    const result = await paymentsService.getPaymentTypes();
    res.status(200).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error deleting document', error });
  }
}

async function getTransactions(req: Request, res: Response) {
  try {
    const result = await paymentsService.getTransactions(req.body);
    res.status(200).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error deleting document', error });
  }
}





export default router;
