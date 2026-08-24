const express = require('express');
const app = express();
const port = process.env.PORT || 8080;

app.get('/', (req, res) => {
  res.status(200).json({
    status: 'success',
    message: 'Welcome to your Scalable Cloud-Native Web Platform on Azure!',
    architecture: 'Azure Front Door ➔ App Service ➔ Azure SQL / Blob Storage',
    timestamp: new Date().toISOString()
  });
});

app.get('/health', (req, res) => {
  res.status(200).send('OK');
});

app.listen(port, () => {
  console.log(`Server is running on port ${port}`);
});
