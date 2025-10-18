import { PDFDocument, rgb, StandardFonts } from 'pdf-lib';
import { S3 } from 'aws-sdk';
import fs from 'fs';
import path from 'path';
import QRCode from 'qrcode';

interface Director {
  name: string;
  nin: string;
  dob: string;
  kyc_status: string;
}

interface Shareholder {
  name: string;
  shareholding: string;
  kyc_status: string;

}

interface BeneficialOwner {
  name: string;
  shareholding: string;
  kyc_status: string;

}

interface CompanyInfo {
  companyName: string;
  registrationNumber: string;
  address: string;
  TIN: string;
  screeningResult: string;
  directors: Director[];
  shareholders: Shareholder[];
  beneficialOwners: BeneficialOwner[];
  companyId: string;
  clientComment: string;
  businessVerification:any
}

export default class PDFUtility {
  private s3: S3;

  constructor() {
    this.s3 = new S3({
      apiVersion: '2006-03-01',
      region: process.env.AWS_REGION,
      credentials: {
        accessKeyId: process.env.AWS_ACCESS_KEY_ID || "",
        secretAccessKey: process.env.AWS_SECRET_ACCESS_KEY || ""
      }
    });
  }

  async GenerateCompanyScreeningReport(companyInfo: CompanyInfo): Promise<string> {
    const pdfBuffer = await this.createPdf(companyInfo);
    const pdfUrl = await this.uploadToS3(pdfBuffer, `${companyInfo.companyName}_ScreeningReport.pdf`, 'application/pdf');
    return pdfUrl;
  }

  private async createPdf(companyInfo: CompanyInfo): Promise<Buffer> {
    const pdfDoc = await PDFDocument.create();
    const page = pdfDoc.addPage([600, 800]);
    const timesRomanFont = await pdfDoc.embedFont(StandardFonts.TimesRoman);
    const timesRomanBoldFont = await pdfDoc.embedFont(StandardFonts.TimesRomanBold);

    const fontSize = 12;
    const titleFontSize = 16;
    const sectionTitleFontSize = 14;
    const lineSpacing = 15;

    // Add the logo on the left
    const logoBytes = fs.readFileSync(path.resolve(__dirname, '../../logo.png')); // Replace with your actual logo path
    const logoImage = await pdfDoc.embedPng(logoBytes);
    page.drawImage(logoImage, {
      x: 50, // Left side
      y: page.getHeight() - 100, // Adjust the y position to give it space
      width: 80,
      height: 50,
    });

    // Generate QR code with the dynamic URL and place it on the right
    const qrCodeUrl = `${process.env.SITE_URL}connections/web-wallet?company_id=${companyInfo.companyId}`;
    const qrCodeDataUrl = await QRCode.toDataURL(qrCodeUrl);
    const qrCodeImageBytes = qrCodeDataUrl.split(',')[1]; // Get base64 part of the data URL
    const qrCodeBuffer = Buffer.from(qrCodeImageBytes, 'base64');
    const qrCodeImage = await pdfDoc.embedPng(qrCodeBuffer);

    page.drawImage(qrCodeImage, {
      x: page.getWidth() - 130, // Right side
      y: page.getHeight() - 100,
      width: 80,
      height: 80,
    });

    // Add the title
    page.drawText('Entity Status Report', {
      x: 150, // Centered between logo and QR code
      y: page.getHeight() - 50,
      size: titleFontSize,
      font: timesRomanBoldFont,
      color: rgb(0, 0, 0),
    });

    // Company Information Section
    let yPosition = page.getHeight() - 150;
    page.drawText('Company', {
      x: 50,
      y: yPosition,
      size: sectionTitleFontSize,
      font: timesRomanBoldFont,
      color: rgb(0, 0, 0),
    });

    yPosition -= lineSpacing;
    page.drawText(`Name of the company: ${companyInfo.companyName}`, {
      x: 50,
      y: yPosition,
      size: fontSize,
      font: timesRomanFont,
      color: rgb(0, 0, 0),
    });

    yPosition -= lineSpacing;
    page.drawText(`Registration number: ${companyInfo.registrationNumber}`, {
      x: 50,
      y: yPosition,
      size: fontSize,
      font: timesRomanFont,
      color: rgb(0, 0, 0),
    });

    yPosition -= lineSpacing;
    page.drawText(`Address: ${companyInfo.address}`, {
      x: 50,
      y: yPosition,
      size: fontSize,
      font: timesRomanFont,
      color: rgb(0, 0, 0),
    });



    yPosition -= lineSpacing;
    page.drawText(`Screening result: ${companyInfo.screeningResult}`, {
      x: 50,
      y: yPosition,
      size: fontSize,
      font: timesRomanFont,
      color: rgb(0, 0, 0),
    });

    yPosition -= lineSpacing;
    page.drawText(`Client Comment: ${companyInfo.clientComment}`, {
      x: 50,
      y: yPosition,
      size: fontSize,
      font: timesRomanFont,
      color: rgb(0, 0, 0),
    });

    

    // Directors Section
    yPosition -= 2 * lineSpacing;
    page.drawText('Directors', {
      x: 50,
      y: yPosition,
      size: sectionTitleFontSize,
      font: timesRomanBoldFont,
      color: rgb(0, 0, 0),
    });

    yPosition -= lineSpacing;
    companyInfo.directors.forEach((director) => {
      page.drawText(`Name: ${director.name}`, {
        x: 50,
        y: yPosition,
        size: fontSize,
        font: timesRomanFont,
        color: rgb(0, 0, 0),
      });
      yPosition -= lineSpacing;

      page.drawText(`NIN/Passport No.: ${director.nin}`, {
        x: 50,
        y: yPosition,
        size: fontSize,
        font: timesRomanFont,
        color: rgb(0, 0, 0),
      });
      yPosition -= lineSpacing;

      page.drawText(`DOB: ${director.dob}`, {
        x: 50,
        y: yPosition,
        size: fontSize,
        font: timesRomanFont,
        color: rgb(0, 0, 0),
      });
      yPosition -= 2 * lineSpacing;

      page.drawText(`KYC Status: ${director.kyc_status}`, {
        x: 50,
        y: yPosition,
        size: fontSize,
        font: timesRomanFont,
        color: rgb(0, 0, 0),
      });
      yPosition -= 2 * lineSpacing;

    });

    // Shareholders Section
    yPosition -= lineSpacing;
    page.drawText('Shareholders', {
      x: 50,
      y: yPosition,
      size: sectionTitleFontSize,
      font: timesRomanBoldFont,
      color: rgb(0, 0, 0),
    });

    page.drawLine({
      start: { x: 50, y: yPosition - 3 },
      end: { x: 120, y: yPosition - 3 },
      thickness: 1,
      color: rgb(0, 0, 0),
    });

    yPosition -= lineSpacing;
    companyInfo.shareholders.forEach((shareholder) => {
      page.drawText(`Name: ${shareholder.name}`, {
        x: 50,
        y: yPosition,
        size: fontSize,
        font: timesRomanFont,
        color: rgb(0, 0, 0),
      });
      yPosition -= lineSpacing;

      page.drawText(`Shareholding: ${shareholder.shareholding}`, {
        x: 50,
        y: yPosition,
        size: fontSize,
        font: timesRomanFont,
        color: rgb(0, 0, 0),
      });
      yPosition -= 2 * lineSpacing;
    });

    // Ultimate Beneficial Owners Section
    yPosition -= lineSpacing;
    page.drawText('Ultimate Beneficial Owners', {
      x: 50,
      y: yPosition,
      size: sectionTitleFontSize,
      font: timesRomanBoldFont,
      color: rgb(0, 0, 0),
    });

    page.drawLine({
      start: { x: 50, y: yPosition - 3 },
      end: { x: 220, y: yPosition - 3 },
      thickness: 1,
      color: rgb(0, 0, 0),
    });

    yPosition -= lineSpacing;
    companyInfo.beneficialOwners.forEach((owner) => {
      page.drawText(`Name: ${owner.name}`, {
        x: 50,
        y: yPosition,
        size: fontSize,
        font: timesRomanFont,
        color: rgb(0, 0, 0),
      });
      yPosition -= lineSpacing;

      page.drawText(`Shareholding: ${owner.shareholding}`, {
        x: 50,
        y: yPosition,
        size: fontSize,
        font: timesRomanFont,
        color: rgb(0, 0, 0),
      });
      yPosition -= 2 * lineSpacing;

      page.drawText(`KYC Status: ${owner.kyc_status}`, {
        x: 50,
        y: yPosition,
        size: fontSize,
        font: timesRomanFont,
        color: rgb(0, 0, 0),
      });
      yPosition -= 2 * lineSpacing;
    });




    const pdfBytes = await pdfDoc.save();
    return Buffer.from(pdfBytes);
  }

  private async uploadToS3(buffer: Buffer, filename: string, mimeType: string): Promise<string> {
    const params = {
      Bucket: process.env.AWS_S3_BUCKET_NAME!,
      Key: filename,
      Body: buffer,
      ContentType: mimeType    };

    const uploadResult = await this.s3.upload(params).promise();
    return uploadResult.Location;
  }
}
