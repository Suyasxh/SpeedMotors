/**
 * Speed Motors Automobiles
 * Main Application Entry Point
 */

require('dotenv').config();
const { testConnection } = require('./database/config');

// Test database connection
testConnection()
  .then(connected => {
    if (connected) {
      console.log('Database connection successful!');
    } else {
      console.warn('Failed to connect to the database. Starting server without database functionality.');
    }
    // Start the server regardless of database connection
    require('./backend/server');
  })
  .catch(error => {
    console.warn('Error connecting to database:', error.message);
    console.log('Starting server without database functionality...');
    // Start the server regardless of database connection error
    require('./backend/server');
  });