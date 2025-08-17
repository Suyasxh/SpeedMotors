/**
 * Database Migration Script for SpeedMotors Automobiles
 * Handles database setup, migrations, and seeding
 */

const fs = require('fs');
const path = require('path');
const { pool, query } = require('./config');
require('dotenv').config();

// Migration table to track applied migrations
async function createMigrationTable() {
  const sql = `
    CREATE TABLE IF NOT EXISTS migrations (
      id INT AUTO_INCREMENT PRIMARY KEY,
      name VARCHAR(255) NOT NULL,
      applied_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    );
  `;
  
  try {
    await query(sql);
    console.log('Migration table created or already exists');
  } catch (error) {
    console.error('Error creating migration table:', error.message);
    throw error;
  }
}

// Check if a migration has been applied
async function isMigrationApplied(migrationName) {
  const sql = 'SELECT COUNT(*) as count FROM migrations WHERE name = ?';
  
  try {
    const result = await query(sql, [migrationName]);
    return result[0].count > 0;
  } catch (error) {
    console.error(`Error checking migration ${migrationName}:`, error.message);
    throw error;
  }
}

// Record a migration as applied
async function recordMigration(migrationName) {
  const sql = 'INSERT INTO migrations (name) VALUES (?)';
  
  try {
    await query(sql, [migrationName]);
    console.log(`Migration ${migrationName} recorded as applied`);
  } catch (error) {
    console.error(`Error recording migration ${migrationName}:`, error.message);
    throw error;
  }
}

// Apply a migration file
async function applyMigration(migrationFile) {
  const migrationPath = path.join(__dirname, 'migrations', migrationFile);
  const migrationSql = fs.readFileSync(migrationPath, 'utf8');
  
  try {
    // Split the SQL file by semicolons to execute multiple statements
    const statements = migrationSql
      .split(';')
      .filter(statement => statement.trim() !== '');
    
    for (const statement of statements) {
      await query(statement);
    }
    
    await recordMigration(migrationFile);
    console.log(`Migration ${migrationFile} applied successfully`);
    return true;
  } catch (error) {
    console.error(`Error applying migration ${migrationFile}:`, error.message);
    throw error;
  }
}

// Run all pending migrations
async function runMigrations() {
  try {
    // Create migrations directory if it doesn't exist
    const migrationsDir = path.join(__dirname, 'migrations');
    if (!fs.existsSync(migrationsDir)) {
      fs.mkdirSync(migrationsDir);
    }
    
    // Create migration table if it doesn't exist
    await createMigrationTable();
    
    // Get all migration files and sort them
    const migrationFiles = fs.readdirSync(migrationsDir)
      .filter(file => file.endsWith('.sql'))
      .sort();
    
    // Apply each migration if not already applied
    for (const migrationFile of migrationFiles) {
      const isApplied = await isMigrationApplied(migrationFile);
      
      if (!isApplied) {
        await applyMigration(migrationFile);
      } else {
        console.log(`Migration ${migrationFile} already applied, skipping`);
      }
    }
    
    console.log('All migrations completed successfully');
    return true;
  } catch (error) {
    console.error('Migration process failed:', error.message);
    throw error;
  }
}

// Seed the database with initial data
async function seedDatabase() {
  try {
    // Create seeds directory if it doesn't exist
    const seedsDir = path.join(__dirname, 'seeds');
    if (!fs.existsSync(seedsDir)) {
      fs.mkdirSync(seedsDir);
    }
    
    // Get all seed files and sort them
    const seedFiles = fs.readdirSync(seedsDir)
      .filter(file => file.endsWith('.sql'))
      .sort();
    
    // Apply each seed file
    for (const seedFile of seedFiles) {
      const seedPath = path.join(seedsDir, seedFile);
      const seedSql = fs.readFileSync(seedPath, 'utf8');
      
      // Split the SQL file by semicolons to execute multiple statements
      const statements = seedSql
        .split(';')
        .filter(statement => statement.trim() !== '');
      
      for (const statement of statements) {
        await query(statement);
      }
      
      console.log(`Seed file ${seedFile} applied successfully`);
    }
    
    console.log('Database seeding completed successfully');
    return true;
  } catch (error) {
    console.error('Database seeding failed:', error.message);
    throw error;
  }
}

// Main function to run migrations and seed the database
async function setupDatabase() {
  try {
    await runMigrations();
    await seedDatabase();
    console.log('Database setup completed successfully');
    return true;
  } catch (error) {
    console.error('Database setup failed:', error.message);
    return false;
  } finally {
    // Close the connection pool
    pool.end();
  }
}

// Run the setup if this script is executed directly
if (require.main === module) {
  setupDatabase()
    .then(success => {
      if (success) {
        console.log('Database setup completed successfully');
        process.exit(0);
      } else {
        console.error('Database setup failed');
        process.exit(1);
      }
    })
    .catch(error => {
      console.error('Unhandled error during database setup:', error);
      process.exit(1);
    });
}

module.exports = {
  runMigrations,
  seedDatabase,
  setupDatabase
};