import request from 'request';
import crypto from 'crypto';
import fs from 'fs';
import FormData from 'form-data';
import axios, { AxiosRequestConfig, AxiosResponse } from 'axios';


const SUMSUB_APP_TOKEN = process.env.SUMSUB_KEY || 'YOUR_SUMSUB_APP_TOKEN';
const SUMSUB_SECRET_KEY = process.env.SUMSUB_SECRET || 'YOUR_SUMSUB_SECRET_KEY';
const SUMSUB_BASE_URL = process.env.SUMSUB_URL || 'https://api.sumsub.com';

interface SumsubConfig extends AxiosRequestConfig {
  baseURL: string;
  url?: string; // Make url optional
  method: 'post' | 'get';
  headers: any;
  data?: any;
}

class SUMSUB {
  private apiKey: string;
  private secretKey: string;
  private rootUrl: string;

  constructor() {
    this.apiKey = SUMSUB_APP_TOKEN;
    this.secretKey = SUMSUB_SECRET_KEY;
    this.rootUrl = SUMSUB_BASE_URL;


  }

  private createSignature(method: string, url: string, body?: string): { headers: any } {
    const ts = Math.floor(Date.now() / 1000);
    let valueToSign = ts + method.toUpperCase() + url;
    if (body) {
      valueToSign += body;
    }

    ////console.log(`Value to sign: ${valueToSign}`);  // Log value to sign

    const signature = crypto.createHmac('sha256', this.secretKey).update(valueToSign).digest('hex');

    ////console.log(`Generated signature: ${signature}`);  // Log generated signature

    const headers: any = {
      'X-App-Token': this.apiKey,
      'X-App-Access-Ts': ts.toString(),
      'X-App-Access-Sig': signature,
      'Accept': 'application/json'
    };

    if (body) {
      headers['Content-Type'] = 'application/json';
    }

    return { headers };
  }

  private async sendRequest(method: string, endpoint: string, body?: any): Promise<any> {
    const url = `${this.rootUrl}${endpoint}`;
    const { headers } = this.createSignature(method, endpoint, body ? JSON.stringify(body) : undefined);

    //console.log(`Request URL: ${url}`);  // Log request URL
    ////console.log(`Request Headers: ${JSON.stringify(headers)}`);  // Log request headers
    if (body) {
      ////console.log(`Request Body: ${JSON.stringify(body)}`);  // Log request body
    }

    const options = {
      method: method,
      url: url,
      headers: headers,
      json: true,
      body: body
    };

    return new Promise((resolve, reject) => {
      request(options, (error:any, response:any, responseBody:any) => {
        if (error) {
          //console.log(`rejected Body==>: ${error}`);  // Log response body
        }
        if (response.statusCode >= 200 && response.statusCode < 300) {
          //console.log(`Response Body==>: ${JSON.stringify(responseBody)}`);  // Log response body

          resolve(responseBody);
        } else {
          //console.log(`Response Status Code: ${response.statusCode}`);  // Log response status code
          //console.log(`Response Body: ${JSON.stringify(responseBody)}`);  // Log response body
          resolve(responseBody);
        }
      });
    });
  }

  public async requestCheck(applicantId: string): Promise<any> {
    const endpoint = `/resources/applicants/${applicantId}/status/pending`;
    return this.sendRequest('POST', endpoint);
  }




  public async getCompanyData(applicantId: string): Promise<any> {
    const endpoint = `/resources/checks/latest?applicantId='${applicantId}'&type=COMPANY`;
    return await this.sendRequest('GET', endpoint);
  }


  public async generateLink(externalUserId: string): Promise<any> {
    const level = "basic-kyc-level";
    const endpoint = `/resources/sdkIntegrations/levels/${level}/websdkLink?externalUserId=${externalUserId}&ttlInSecs=7200`;
    const body = {
      externalUserId,
    };
    return await this.sendRequest('POST', endpoint, body);
  }

  public createApplicant(firstName: string, lastName: string, dob: string, externalUserId: string, email: string, phone: string, country: string, placeOfBirth: string): Promise<any> {
    const endpoint = '/resources/applicants?levelName=sanction-basic';
    const body = {
      externalUserId,
      email,
      phone,
      fixedInfo: {
        firstName,
        lastName,
        country,
        placeOfBirth
      }
    };

    return this.sendRequest('POST', endpoint, body);
  }

  public updateApplicantInfo(applicantId:string, firstName: string, lastName: string, dob: string, externalUserId: string, email: string, phone: string, country: string, placeOfBirth: string): Promise<any> {
    const endpoint = `/resources/applicants`;
    const body = {
      id:applicantId,
      email,
      phone,
      fixedInfo: {
        firstName,
        lastName,
        country,
        placeOfBirth
      }
    };

    return this.sendRequest('PATCH', endpoint, body);
  }

  

  public createCompanyApplicant(companyName: string, externalUserId: string, email: string, phone: string, country: string): Promise<any> {
    const endpoint = '/resources/applicants?levelName=business-level-2';
    const body = {
      externalUserId,
      email,
      phone,
      companyInfo: {
        companyName,
        country
      }
    };

    return this.sendRequest('POST', endpoint, body);
  }

  private createMultipartSignature(method: string, endpoint: string): { headers: any } {
    const ts = Math.floor(Date.now() / 1000);
    const valueToSign = ts + method.toUpperCase() + endpoint;

    const signature = crypto.createHmac('sha256', this.secretKey).update(valueToSign).digest('hex');

    return {
      headers: {
        'X-App-Token': this.apiKey,
        'X-App-Access-Ts': ts.toString(),
        'X-App-Access-Sig': signature,
      }
    };
  }


  public async addS3DocumentOld(applicantId: string, s3Url: string, country: string, idDocSubType: string): Promise<any> {
    try {
      // Step 1: Fetch document from S3 URL
      const s3Response = await axios.get(s3Url, { responseType: 'arraybuffer' });
      const documentContent = s3Response.data;

      // Step 2: Prepare metadata
      const metadata = {
        idDocType: 'COMPANY_DOC',
        country,
        idDocSubType
      };

      // Step 3: Create form-data for multipart request
      const form = new FormData();
      form.append('metadata', JSON.stringify(metadata));
      form.append('content', documentContent, { filename: 'document.png', contentType: s3Response.headers['content-type'] });

      // Step 4: Create signature
      const endpoint = `/resources/applicants/${applicantId}/info/idDoc`;
      const ts = Math.floor(Date.now() / 1000);



      const valueToSign = ts + 'POST' + endpoint + metadata // Make sure this matches Sumsub's requirements
      const signature = crypto.createHmac('sha256', this.secretKey).update(valueToSign).digest('hex');

      // Step 5: Prepare headers
      const headers = {
        'X-App-Token': this.apiKey,
        'X-App-Access-Ts': ts.toString(),
        'X-App-Access-Sig': signature,
        ...form.getHeaders()
      };
      const url = `${this.rootUrl}${endpoint}`;

      //console.log("CONETNET", url, form, { headers })

      // Step 6: Send request to Sumsub
      const response = await axios.post(url, form, { headers });

      //console.log("Document upload response:", response.data);
      return response.data;

    } catch (error) {
      //console.error("Error adding S3 document:", error);
      throw error;
    }
  }





  public updateCompanyInfo(applicantId: string, companyData: any): Promise<any> {
    const endpoint = `/resources/applicants/${applicantId}/info/companyInfo`;

    // Body to update the company profile
    const body = {
      companyName: companyData.companyName,
      registrationNumber: companyData.registrationNumber,
      country: companyData.country,
      website: companyData.website,
      noUBOs: companyData.noUBOs,
      beneficiaries: companyData.beneficiaries
    };

    // Use sendRequest to make a PATCH request
    return this.sendRequest('PATCH', endpoint, body);
  }



  public addDocumentOld(applicantId: string): Promise<any> {
    const endpoint = `/resources/applicants/${applicantId}/info/idDoc`;
    const filePath = 'resources/sumsub-logo.png';
    const metadata = { idDocType: 'PASSPORT', country: 'GBR' };

    const form = new FormData();
    form.append('metadata', JSON.stringify(metadata));
    form.append('content', fs.createReadStream(filePath));

    const headers = {
      'X-App-Token': this.apiKey,
      ...form.getHeaders()
    };

    const options = {
      method: 'POST',
      url: `${this.rootUrl}${endpoint}`,
      headers: headers,
      formData: {
        metadata: JSON.stringify(metadata),
        content: fs.createReadStream(filePath)
      }
    };

    return new Promise((resolve, reject) => {
      request(options, (error, response, responseBody) => {
        if (error) {
          return reject(error);
        }
        if (response.statusCode >= 200 && response.statusCode < 300) {
          resolve(JSON.parse(responseBody));
        } else {
          //console.log(`Response Status Code: ${response.statusCode}`);  // Log response status code
          //console.log(`Response Body: ${responseBody}`);  // Log response body
          reject(JSON.parse(responseBody));
        }
      });
    });
  }

  public getApplicantStatus(applicantId: string): Promise<any> {
    const endpoint = `/resources/applicants/${applicantId}/status`;
    return this.sendRequest('GET', endpoint);
  }

  public createAccessToken(externalUserId: string, levelName: string = 'basic-kyc-level', ttlInSecs: number = 600): Promise<any> {
    const endpoint = `/resources/accessTokens?userId=${encodeURIComponent(externalUserId)}&ttlInSecs=${ttlInSecs}&levelName=${encodeURIComponent(levelName)}`;
    return this.sendRequest('POST', endpoint);
  }

  public async getApplicantByExternalId(externalUserId: string): Promise<any> {
    const endpoint = `/resources/applicants/-;externalUserId=${encodeURIComponent(externalUserId)}/one`;
    return await this.sendRequest('GET', endpoint);
  }


  private createSignatureNew(config: AxiosRequestConfig) {
    //console.log('Creating a signature for the request...');
    try {

      const ts = Math.floor(Date.now() / 1000);
      const signature = crypto.createHmac('sha256', SUMSUB_SECRET_KEY);
      signature.update(ts + config.method!.toUpperCase() + config.url!);

      if (config.data instanceof FormData) {
        signature.update(config.data.getBuffer());
      } else if (config.data) {
        signature.update(config.data);
      }

      config.headers = {
        ...config.headers,
        'X-App-Access-Ts': ts.toString(),
        'X-App-Access-Sig': signature.digest('hex'),
        'X-App-Token': this.apiKey,
      };
      //console.log("signatre config", config)

    } catch (error) {
      //console.log("signatre error", error)
    }
    return config;

  }


  public async getApplicantDocumentMetadata(applicantId: string): Promise<any> {
    const endpoint = `/resources/applicants/${applicantId}/documents`;
    return this.sendRequest('GET', endpoint);
  }
  
  public async addS3Document(applicantId: string, s3Url: string, country: string, idDocSubType: string): Promise<any> {
    const method = 'post';
    const url = `/resources/applicants/${applicantId}/info/idDoc`;
    const filePath = './logo.png';

    const s3Response = await axios.get(s3Url, { responseType: 'arraybuffer' });
    const documentContent = s3Response.data;

    // Step 2: Prepare metadata
    const metadata = {
      idDocType: 'COMPANY_DOC',
      country,
      idDocSubType
    };

    // Step 3: Create form-data for multipart request

    const fileName = s3Response.headers['content-disposition'] ? s3Response.headers['content-disposition'].split('filename=')[1] : 'document.pdf'; // Default to 'document.pdf' if filename isn't found
    //console.log(`COMPOSITION:`, fileName)
    const form = new FormData();
    form.append('metadata', JSON.stringify(metadata));
    form.append('content', documentContent, { filename: fileName, contentType: s3Response.headers['content-type'] });

    return this.createSignatureNew({
      method,
      url,
      baseURL: SUMSUB_BASE_URL,
      headers: {
        'Accept': 'application/json',
        ...form.getHeaders(),
      },
      data: form,
    });
  }

  public async executeRequest(config: AxiosRequestConfig) {
    try {
      //console.log("posying data")
      const response = await axios(config);
      //console.log("Response:\n", response.data);
      return response.data;
    } catch (error: any) {
      //console.error("Error during request:\n", error.response?.data || error.message);
      return false;
    }
  }




  public getApplicantData(applicantId: string): Promise<any> {
    const endpoint = `/resources/applicants/${applicantId}/one`;
    return this.sendRequest('GET', endpoint);
  }

  public checkAML(applicantId: string): Promise<any> {
    const endpoint = `/resources/applicants/${applicantId}/recheck/aml`;
    return this.sendRequest('POST', endpoint);
  }

}

export default SUMSUB;
