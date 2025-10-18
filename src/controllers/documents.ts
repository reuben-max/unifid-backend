import express, { Request, Response } from 'express';
import Documents from '../models/documents.model';
import { JWTMiddleware } from '../helpers/jwt.middleware';
import Model from '../helpers/model';
import AWS from 'aws-sdk';
import expressFileUpload from 'express-fileupload';

AWS.config.update({
  accessKeyId: process.env.AWS_ACCESS_KEY_ID,
  secretAccessKey: process.env.AWS_SECRET_ACCESS_KEY,
  region: process.env.AWS_REGION
});

const s3 = new AWS.S3();
const baseUrl = '';

const router = express.Router();
const docService = new Documents();

const applyJWTConditionally = (req: Request, res: Response, next: any) => {
  const exemptedRoutes = ["login"]; // Add any exempted routes here
  if (!exemptedRoutes.includes(req.path.split('/')[1])) {
    JWTMiddleware.verifyToken(req, res, next); // Apply JWT verification
  } else {
    next();
  }
};

const requestMiddleWare = async (req: Request, res: Response, next: any) => {
  const request = {
    request_id: req.body.request_id,
    user_id: req.body.user_id,
  };
  try {
    const rsp: any = await new Model().insertData("request_log", request);
    next();
  } catch (error) {
    return res.status(401).send({ message: "request id exists." });
  }
};


router.get('/getDocumentTypes', getDocumentTypes);

router.get('/getDefaultDocumentTypes', getDefaultDocumentTypes);

router.post('/addDocument', applyJWTConditionally, createDocument);
router.post('/addDP', applyJWTConditionally, createDocument);
router.get('/getcompanydocuments/:id', applyJWTConditionally, getuserDocuments);
router.get('/getDocument/:docId', applyJWTConditionally, getDocument);
router.get('/deleteDocument/:docId', applyJWTConditionally, deleteDocument);
router.get('/getDocumentCustomFields/:docId', applyJWTConditionally, getDocumentCustomFields);

//sending for verification
router.post('/createVericationRequest', applyJWTConditionally, createVericationRequest);
router.get('/getAllRequests', applyJWTConditionally, getAllRequests);
router.get('/getDocumentsToVerify', applyJWTConditionally, getDocumentsToVerify);

router.post('/approveDocument', applyJWTConditionally, approveDocument);
router.get('/getRequest/:requestId', applyJWTConditionally, getRequest);
router.post('/updateRequest/:requestId', applyJWTConditionally, updateRequest);
router.get('/deleteRequest/:requestId', applyJWTConditionally, deleteRequest);


// Add routes for DocumentShareLog
router.post('/sendDocuments', applyJWTConditionally, sendDocuments);
router.post('/requestDocuments', applyJWTConditionally, requestDocuments);
router.post('/accepteDocument', applyJWTConditionally, AcceptDocument);
router.get('/geShareHistory', applyJWTConditionally, getDocumentShareLogs);
router.get('/approvalRequests', applyJWTConditionally, ApprovalRequests);

router.get('/getApprovalRequest/:logId', getDocumentShareLog);
router.post('/updateDocumentShareLog/:logId', applyJWTConditionally, updateDocumentShareLog);
router.get('/deleteDocumentShareLog/:logId', applyJWTConditionally, deleteDocumentShareLog);
router.get('/companyProfile/:id', applyJWTConditionally, companyProfile);



router.post('/createFolder', applyJWTConditionally, createFolder);
router.get('/getFolders', applyJWTConditionally, getFolders);
router.get('/getDocumentsInFolder/:id', applyJWTConditionally, getDocumentsInFolder);
router.post('/deleteFolder', applyJWTConditionally, deleteFolder);
router.post('/editFolder', applyJWTConditionally, editFolder);


async function editFolder(req: Request, res: Response) {
  try {
    const result = await docService.editFolder(req.body);
    res.status(201).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error creating request', error });
  }
}
async function deleteFolder(req: Request, res: Response) {
  try {
    const result = await docService.deleteFolder(req.body);
    res.status(201).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error creating request', error });
  }
}
async function createFolder(req: Request, res: Response) {
  try {
    const result = await docService.createFolder(req.body);
    res.status(201).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error creating request', error });
  }
}
async function getFolders(req: Request, res: Response) {
  try {
    const result = await docService.getFolders(req.body.company_id);
    res.status(201).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error creating request', error });
  }
}

async function getDocumentsInFolder(req: Request, res: Response) {
  try {
    const result = await docService.getDocumentsInFolder(req.params.id);
    res.status(201).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error creating request', error });
  }
}


async function createDocument(req: any, res: Response) {
  try {
    console.log("Creating document with body:", req);
    console.log("Here for uploads");
    if (!req.files || Object.keys(req.files).length === 0) {
      return res.status(400).send(req);
    }

    req.body.company_id = req.body.owner_id
    const companyId = req.body.company_id; // Assuming company_id is provided in the request body
    const folderKey = `${companyId}/`; // Folder key will be the company_id

    const files = req.files as { [fieldname: string]: expressFileUpload.UploadedFile | expressFileUpload.UploadedFile[] };
    const file = files.content as expressFileUpload.UploadedFile;
    const docType = req.body.docType
    const company_id = req.body.company_id
    const issues = req.body.issues || [];
    const isValidKyc = req.body.is_valid_for_kyc || false;

    console.log("These are the fileds we found", req.body);
    



    const fileName = file.name;
    const fileExtension = fileName.split('.').pop(); // Get the file extension

    const doc_id = docService.getRandomString();
    const randomFileName = `${doc_id}.${fileExtension}`;

    const params: any = {
      Bucket: process.env.AWS_S3_BUCKET_NAME,
      Key: `${folderKey}${randomFileName}`,
      Body: file.data,
      ContentType: `application/${fileExtension}`, // Set ContentType based on file extension
      ContentDisposition: 'inline', // Set Content-Disposition to inline
    };

    try {
      const { custome_fields } = req.body;
      const datap = JSON.parse(custome_fields);
      for (const obj of datap) {
        for (const [key, value] of Object.entries(obj)) {
          console.log(`Key: ${key}, Value: ${value}`);
          if (value == null || value == "" || value == undefined) {
            res.status(500).json({ status: 500, message: `Field ${key} is required` });
            return;
          }
        }
      }
    } catch (err) {
      console.log("captured error")
    }

    if (docType == "SOCIAL") {
      const result = await docService.createDocument(req.body);
      res.status(200).send(result);
      return;
    }


    s3.upload(params, async (err: any, data: any) => {
      if (err) {
        console.log(`Error uploading`, err)
        res.status(500).send('Error uploading file');
      } else {
        req.body.document = data.Location;
        req.body.extention = fileExtension;
        req.body.doc_id = doc_id;

        const body = req.body;

        let headers: any = {
          'content-type': 'application/json',
          accept: '*/*',
        };

        const result = await docService.createDocument(body);
        res.status(200).send(result);
      }
    });

  } catch (error) {
    console.log(error);
    res.status(500).send(error);
  }
}

async function getDocumentTypes(req: Request, res: Response) {
  try {
    const result = await docService.getDocumentTypes();
    res.status(201).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error creating request', error });
  }
}
async function getDefaultDocumentTypes(req: Request, res: Response) {
  try {
    const result = await docService.getDefaultDocumentTypes();
    res.status(201).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error creating request', error });
  }
}






async function companyProfile(req: Request, res: Response) {
  try {

    const result = await docService.companyProfile(req.params.id);
    res.status(200).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error fetching requests', error });
  }
}

async function getAllRequests(req: Request, res: Response) {
  try {

    const result = await docService.getAllRequests(req.body.company_id);
    res.status(200).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error fetching requests', error });
  }
}


async function getDocumentsToVerify(req: Request, res: Response) {
  try {

    const result = await docService.getDocumentsToVerify(req.body.company_id);
    res.status(200).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error fetching requests', error });
  }
}
async function approveDocument(req: Request, res: Response) {
  try {

    const result = await docService.approveDocument(req.body);
    res.status(200).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error fetching requests', error });
  }
}

async function AcceptDocument(req: Request, res: Response) {
  try {

    const result = await docService.AcceptDocument(req.body);
    res.status(200).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error fetching requests', error });
  }
}




async function getRequest(req: Request, res: Response) {
  const requestId = req.params.requestId;
  try {
    const result = await docService.getRequestById(requestId);
    res.status(200).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error fetching request', error });
  }
}

async function updateRequest(req: Request, res: Response) {
  const requestId = req.params.requestId;
  try {
    const result = await docService.updateRequest(requestId, req.body);
    res.status(200).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error updating request', error });
  }
}

async function deleteRequest(req: Request, res: Response) {
  const requestId = req.params.requestId;
  try {
    const result = await docService.deleteRequest(requestId);
    res.status(200).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error deleting request', error });
  }
}

// Implement your route handlers for DocumentShareLog
async function requestDocuments(req: Request, res: Response) {
  try {
    const result = await docService.requestDocuments(req.body);
    res.status(201).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error creating document share log', error });
  }
}

async function sendDocuments(req: Request, res: Response) {
  try {
    const result = await docService.sendDocuments(req.body);
    res.status(201).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error creating document share log', error });
  }
}


async function getDocumentShareLogs(req: Request, res: Response) {
  try {
    const result = await docService.shareHistory(req.body);
    res.status(200).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error fetching document share logs', error });
  }
}


async function ApprovalRequests(req: Request, res: Response) {
  try {
    const result = await docService.ApprovalRequests(req.body);
    res.status(200).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error fetching document share logs', error });
  }
}



async function getDocumentShareLog(req: Request, res: Response) {
  const logId = req.params.logId;
  try {
    const result = await docService.getDocumentShareLogById(logId);
    res.status(200).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error fetching document share log', error });
  }
}

async function updateDocumentShareLog(req: Request, res: Response) {
  const logId = req.params.logId;
  try {
    const result = await docService.updateDocumentShareLog(logId, req.body);
    res.status(200).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error updating document share log', error });
  }
}


async function deleteDocumentShareLog(req: Request, res: Response) {
  const logId = req.params.logId;
  try {
    const result = await docService.deleteDocumentShareLog(logId);
    res.status(200).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error deleting document share log', error });
  }
}
async function getDocumentCustomFields(req: Request, res: Response) {
  const logId = req.params.docId;
  try {
    const result = await docService.getDocumentCustomFields(logId);
    res.status(200).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error deleting document share log', error });
  }
}

async function createVericationRequest(req: Request, res: Response) {
  try {
    // Implement the logic for requesting documents here
    const result = await docService.createVerificationRequest(req.body);
    res.status(200).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error requesting documents', error });
  }
}





// Implement your route handlers

async function getuserDocuments(req: Request, res: Response) {
  try {
    const sent_company_id = req.params.id
    const result = await docService.getuserDocuments(sent_company_id, req.body);
    res.status(200).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error fetching documents', error });
  }
}

async function getDocument(req: Request, res: Response) {
  const docId = req.params.docId;
  try {
    const result = await docService.getDocumentById(docId);
    res.status(200).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error fetching document', error });
  }
}

async function updateDocument(req: Request, res: Response) {
  const docId = req.params.docId;
  try {
    const result = await docService.updateDocument(docId, req.body);
    res.status(200).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error updating document', error });
  }
}

async function deleteDocument(req: Request, res: Response) {
  const docId = req.params.docId;
  const company_id = req.body.userId;
  try {
    const result = await docService.deleteDocument(company_id, docId);
    res.status(200).json(result);
  } catch (error) {
    res.status(500).json({ message: 'Error deleting document', error });
  }
}







export default router;
