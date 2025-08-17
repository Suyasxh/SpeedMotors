/**
 * Database Seeder
 * Initializes the database with sample data for development
 */

require('dotenv').config();
const { query, transaction } = require('./config');
const bcrypt = require('bcryptjs');
const { v4: uuidv4 } = require('uuid');

// Sample data for seeding
const users = [
  {
    email: 'admin@speedmotors.com',
    password: 'admin123',
    firstName: 'Admin',
    lastName: 'User',
    phone: '555-123-4567',
    role: 'admin'
  },
  {
    email: 'sales@speedmotors.com',
    password: 'sales123',
    firstName: 'Sales',
    lastName: 'Representative',
    phone: '555-234-5678',
    role: 'sales'
  },
  {
    email: 'service@speedmotors.com',
    password: 'service123',
    firstName: 'Service',
    lastName: 'Technician',
    phone: '555-345-6789',
    role: 'service'
  },
  {
    email: 'customer@example.com',
    password: 'customer123',
    firstName: 'John',
    lastName: 'Doe',
    phone: '555-456-7890',
    role: 'customer'
  }
];

const vehicles = [
  {
    make: 'Toyota',
    model: 'Camry',
    year: 2023,
    color: 'Silver',
    vin: 'ABC123456789XYZ01',
    price: 28999.99,
    mileage: 0,
    status: 'available',
    features: JSON.stringify(['Bluetooth', 'Backup Camera', 'Lane Assist', 'Cruise Control'])
  },
  {
    make: 'Honda',
    model: 'Civic',
    year: 2022,
    color: 'Blue',
    vin: 'DEF123456789XYZ02',
    price: 24999.99,
    mileage: 5000,
    status: 'available',
    features: JSON.stringify(['Bluetooth', 'Backup Camera', 'Heated Seats'])
  },
  {
    make: 'Ford',
    model: 'F-150',
    year: 2023,
    color: 'Black',
    vin: 'GHI123456789XYZ03',
    price: 45999.99,
    mileage: 1000,
    status: 'available',
    features: JSON.stringify(['Tow Package', '4WD', 'Leather Seats', 'Navigation'])
  },
  {
    make: 'Tesla',
    model: 'Model 3',
    year: 2023,
    color: 'Red',
    vin: 'JKL123456789XYZ04',
    price: 52999.99,
    mileage: 0,
    status: 'available',
    features: JSON.stringify(['Autopilot', 'Premium Sound', 'Glass Roof'])
  }
];

const parts = [
  {
    name: 'Oil Filter',
    partNumber: 'OF-12345',
    category: 'Maintenance',
    description: 'Standard oil filter for most vehicles',
    price: 9.99,
    stockQuantity: 50
  },
  {
    name: 'Brake Pads',
    partNumber: 'BP-67890',
    category: 'Brakes',
    description: 'Front brake pads, ceramic',
    price: 49.99,
    stockQuantity: 30
  },
  {
    name: 'Air Filter',
    partNumber: 'AF-54321',
    category: 'Maintenance',
    description: 'Engine air filter, standard size',
    price: 14.99,
    stockQuantity: 40
  },
  {
    name: 'Spark Plugs',
    partNumber: 'SP-98765',
    category: 'Ignition',
    description: 'Iridium spark plugs, set of 4',
    price: 29.99,
    stockQuantity: 25
  }
];

// Seed the database
async function seedDatabase() {
  try {
    console.log('Starting database seeding...');
    
    // Seed users
    console.log('Seeding users...');
    for (const user of users) {
      // Check if user already exists
      const existingUsers = await query('SELECT * FROM users WHERE email = ?', [user.email]);
      if (existingUsers.length === 0) {
        // Hash password
        const salt = await bcrypt.genSalt(10);
        const hashedPassword = await bcrypt.hash(user.password, salt);
        
        // Insert user
        const userId = uuidv4();
        await query(
          'INSERT INTO users (user_id, email, password, first_name, last_name, phone, role) VALUES (?, ?, ?, ?, ?, ?, ?)',
          [userId, user.email, hashedPassword, user.firstName, user.lastName, user.phone, user.role]
        );
        
        // If customer, create customer record
        if (user.role === 'customer') {
          const customerId = uuidv4();
          await query(
            'INSERT INTO customers (customer_id, user_id, address, city, state, zip_code) VALUES (?, ?, ?, ?, ?, ?)',
            [customerId, userId, '123 Main St', 'Anytown', 'CA', '12345']
          );
        }
        
        console.log(`Created user: ${user.email}`);
      } else {
        console.log(`User already exists: ${user.email}`);
      }
    }
    
    // Seed vehicles
    console.log('Seeding vehicles...');
    for (const vehicle of vehicles) {
      // Check if vehicle already exists
      const existingVehicles = await query('SELECT * FROM vehicles WHERE vin = ?', [vehicle.vin]);
      if (existingVehicles.length === 0) {
        // Insert vehicle
        const vehicleId = uuidv4();
        await query(
          'INSERT INTO vehicles (vehicle_id, make, model, year, color, vin, price, mileage, status, features) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)',
          [vehicleId, vehicle.make, vehicle.model, vehicle.year, vehicle.color, vehicle.vin, vehicle.price, vehicle.mileage, vehicle.status, vehicle.features]
        );
        
        console.log(`Created vehicle: ${vehicle.year} ${vehicle.make} ${vehicle.model}`);
      } else {
        console.log(`Vehicle already exists: ${vehicle.vin}`);
      }
    }
    
    // Seed parts
    console.log('Seeding parts...');
    for (const part of parts) {
      // Check if part already exists
      const existingParts = await query('SELECT * FROM parts WHERE part_number = ?', [part.partNumber]);
      if (existingParts.length === 0) {
        // Insert part
        const partId = uuidv4();
        await query(
          'INSERT INTO parts (part_id, name, part_number, category, description, price, stock_quantity) VALUES (?, ?, ?, ?, ?, ?, ?)',
          [partId, part.name, part.partNumber, part.category, part.description, part.price, part.stockQuantity]
        );
        
        console.log(`Created part: ${part.name}`);
      } else {
        console.log(`Part already exists: ${part.partNumber}`);
      }
    }
    
    console.log('Database seeding completed successfully!');
  } catch (error) {
    console.error('Error seeding database:', error);
  }
}

// Run the seeder
seedDatabase();