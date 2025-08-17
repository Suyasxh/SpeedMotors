/**
 * Database Configuration for SpeedMotors Automobiles
 * MySQL Database Connection Settings
 */

const mysql = require('mysql2/promise');
require('dotenv').config();

// Database connection configuration
const dbConfig = {
  host: process.env.DB_HOST || 'localhost',
  port: process.env.DB_PORT || 3306,
  user: process.env.DB_USER || 'speedmotors_user',
  password: process.env.DB_PASSWORD || 'your_password_here',
  database: process.env.DB_NAME || 'speedmotors_db',
  waitForConnections: true,
  connectionLimit: 10,
  queueLimit: 0,
  timezone: '+00:00'
};

// Create a connection pool
const pool = mysql.createPool(dbConfig);

// Test database connection
async function testConnection() {
  try {
    const connection = await pool.getConnection();
    console.log('Database connection established successfully!');
    connection.release();
    return true;
  } catch (error) {
    console.error('Error connecting to the database:', error.message);
    if (error.code === 'ER_ACCESS_DENIED_ERROR') {
      console.error('Database access denied. Please check your username and password in the .env file.');
    } else if (error.code === 'ECONNREFUSED') {
      console.error('Could not connect to MySQL server. Please make sure it is running.');
    } else if (error.code === 'ER_BAD_DB_ERROR') {
      console.error(`Database '${dbConfig.database}' does not exist. Please create it first.`);
    }
    return false;
  }
}

// Execute a query with parameters
async function query(sql, params) {
  try {
    // Use transaction connection if available, otherwise use pool
    if (transactionConnection) {
      const [results] = await transactionConnection.execute(sql, params);
      return results;
    } else {
      const [results] = await pool.execute(sql, params);
      return results;
    }
  } catch (error) {
    console.error('Database query error:', error.message);
    // Add more specific error handling
    if (error.code === 'ER_ACCESS_DENIED_ERROR') {
      console.error('Database access denied during query execution.');
    } else if (error.code === 'ECONNREFUSED') {
      console.error('Database connection lost during query execution.');
    } else if (error.code === 'ER_BAD_DB_ERROR') {
      console.error(`Database '${dbConfig.database}' does not exist.`);
    }
    // Throw the error to be caught by transaction handlers
    throw error;
  }
}

// Transaction helper
async function transaction(callback) {
  const connection = await pool.getConnection();
  await connection.beginTransaction();
  
  try {
    const result = await callback(connection);
    await connection.commit();
    return result;
  } catch (error) {
    await connection.rollback();
    throw error;
  } finally {
    connection.release();
  }
}

// Transaction connection
let transactionConnection = null;

// Begin transaction
async function beginTransaction() {
  transactionConnection = await pool.getConnection();
  await transactionConnection.beginTransaction();
}

// Commit transaction
async function commit() {
  if (transactionConnection) {
    await transactionConnection.commit();
    transactionConnection.release();
    transactionConnection = null;
  }
}

// Rollback transaction
async function rollback() {
  if (transactionConnection) {
    await transactionConnection.rollback();
    transactionConnection.release();
    transactionConnection = null;
  }
}

module.exports = {
  pool,
  query,
  transaction,
  testConnection,
  beginTransaction,
  commit,
  rollback
};