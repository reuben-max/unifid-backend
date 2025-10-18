import express from 'express';
import bodyParser from 'body-parser';
import cors from 'cors';
import dotenv from 'dotenv';
import expressFileUpload from 'express-fileupload';
import CronService from './helpers/cron';

// Importing the route modules
import userRoutes from './controllers/user'; // Adjust the path as per your project structure
import kycroutes from './controllers/documents'; // Adjust the path as per your project structure
import payments from './controllers/payments'; 
import admin from './controllers/admin'; 
import settings from './controllers/settings'

 
dotenv.config();

const app = express();
const PORT = process.env.PORT || 3000; // Default to 3000 if PORT is not in environment


app.use(cors());
app.use(expressFileUpload()); // Use express-fileupload before body-parser
app.use(bodyParser.json());


// Using the routes
app.use('/users', userRoutes);
app.use('/kyc', kycroutes);
app.use('/payments', payments);
app.use('/settings', settings);
app.use('/admin', admin);
//const cronService = new CronService();

//const apikey = process.env.EXPRESS_APP_OPENAI_API_KEY;

app.post('/api/chat', async (req, res) => {
  try {
    const response = await fetch('https://api.openai.com/v1/chat/completions', {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        'Authorization': "Bearer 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" 
      },
      body: JSON.stringify(req.body)
    });

    const data = await response.json();

    // Log full response if needed
    console.log('Full response:', data);

    // Return the message content to frontend
    if (!res.headersSent) {
      res.json({ message: data.choices?.[0]?.message?.content || "No response from OpenAI" });
    }
  } catch (error) {
    console.error('Error fetching OpenAI response:', error);
    if (!res.headersSent) {
      res.status(500).json({ error: 'Failed to get response from OpenAI' });
    }
  }
});


app.listen(PORT, () => {
  console.log(`Server is running on port ${PORT}`);
});
