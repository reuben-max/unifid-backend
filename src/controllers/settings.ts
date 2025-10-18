import express, { Request, Response } from 'express';
import Settings from '../models/settings.model'; // Update the path as necessary
import { JWTMiddleware } from '../helpers/jwt.middleware';
import Model from '../helpers/model';

const router = express.Router();
const settingsService = new Settings();

const applyJWTConditionally = (req: Request, res: Response, next: any) => {
  const exemptedRoutes = ["login"]; // Add any exempted routes here
  if (!exemptedRoutes.includes(req.path.split('/')[1])) {
    JWTMiddleware.verifyToken(req, res, next); // Apply JWT verification
  } else {
    next();
  }
};

// Routes for share_packs
router.post('/shareParks/create', applyJWTConditionally, createSharePack);
router.get('/shareParks/get/:pack_id', applyJWTConditionally, getSharePack);
router.post('/shareParks/update', applyJWTConditionally, updateSharePack);
router.post('/shareParks/delete', applyJWTConditionally, deleteSharePack);
router.get('/shareParks/list/:pack_type', applyJWTConditionally, listSharePacks);

async function createSharePack(req: Request, res: Response) {
  try {
    const result = await settingsService.createSharePack(req.body);
    res.status(200).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error creating share pack', error });
  }
}

async function getSharePack(req: Request, res: Response) {
  try {
    const result = await settingsService.getSharePack(req.params.pack_id);
    res.status(200).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error fetching share pack', error });
  }
}

async function updateSharePack(req: Request, res: Response) {
  try {
    const result = await settingsService.updateSharePack(req.body);
    res.status(200).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error updating share pack', error });
  }
}

async function deleteSharePack(req: Request, res: Response) {
  try {
    const result = await settingsService.deleteSharePack(req.body);
    res.status(200).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error deleting share pack', error });
  }
}

async function listSharePacks(req: Request, res: Response) {
  try {
    const result = await settingsService.listSharePacks(req.params.pack_type, req.body.company_id);
    res.status(200).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error fetching share packs', error });
  }
}

export default router;


