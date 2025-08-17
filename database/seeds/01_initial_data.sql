-- SpeedMotors Automobiles - Initial Seed Data

USE speedmotors_db;

-- Insert Admin User
INSERT INTO users (user_id, email, password_hash, first_name, last_name, phone, role)
VALUES (
    'admin-001', 
    'admin@speedmotors.com', 
    '$2a$10$XQxBZZBvY3qK5wgOzpYH.eJqU4XVXQEFQu7oa9.YgRKh7.gTmR3Oe', -- hashed 'admin123'
    'Admin', 
    'User', 
    '555-123-4567', 
    'admin'
);

-- Insert Sales Representatives
INSERT INTO users (user_id, email, password_hash, first_name, last_name, phone, role)
VALUES 
    ('sales-001', 'john.doe@speedmotors.com', '$2a$10$XQxBZZBvY3qK5wgOzpYH.eJqU4XVXQEFQu7oa9.YgRKh7.gTmR3Oe', 'John', 'Doe', '555-234-5678', 'sales'),
    ('sales-002', 'jane.smith@speedmotors.com', '$2a$10$XQxBZZBvY3qK5wgOzpYH.eJqU4XVXQEFQu7oa9.YgRKh7.gTmR3Oe', 'Jane', 'Smith', '555-345-6789', 'sales');

-- Insert Service Technicians
INSERT INTO users (user_id, email, password_hash, first_name, last_name, phone, role)
VALUES 
    ('service-001', 'mike.tech@speedmotors.com', '$2a$10$XQxBZZBvY3qK5wgOzpYH.eJqU4XVXQEFQu7oa9.YgRKh7.gTmR3Oe', 'Mike', 'Johnson', '555-456-7890', 'service'),
    ('service-002', 'sarah.tech@speedmotors.com', '$2a$10$XQxBZZBvY3qK5wgOzpYH.eJqU4XVXQEFQu7oa9.YgRKh7.gTmR3Oe', 'Sarah', 'Williams', '555-567-8901', 'service');

-- Insert Customer Users
INSERT INTO users (user_id, email, password_hash, first_name, last_name, phone, role)
VALUES 
    ('cust-001', 'robert.customer@example.com', '$2a$10$XQxBZZBvY3qK5wgOzpYH.eJqU4XVXQEFQu7oa9.YgRKh7.gTmR3Oe', 'Robert', 'Brown', '555-678-9012', 'customer'),
    ('cust-002', 'lisa.customer@example.com', '$2a$10$XQxBZZBvY3qK5wgOzpYH.eJqU4XVXQEFQu7oa9.YgRKh7.gTmR3Oe', 'Lisa', 'Jones', '555-789-0123', 'customer'),
    ('cust-003', 'david.customer@example.com', '$2a$10$XQxBZZBvY3qK5wgOzpYH.eJqU4XVXQEFQu7oa9.YgRKh7.gTmR3Oe', 'David', 'Miller', '555-890-1234', 'customer');

-- Insert Customer Records
INSERT INTO customers (customer_id, user_id, address, city, state, postal_code, country)
VALUES 
    ('customer-001', 'cust-001', '123 Main St', 'Springfield', 'IL', '62701', 'USA'),
    ('customer-002', 'cust-002', '456 Oak Ave', 'Riverdale', 'NY', '10471', 'USA'),
    ('customer-003', 'cust-003', '789 Pine Rd', 'Lakeside', 'CA', '92040', 'USA');

-- Insert Vehicles
INSERT INTO vehicles (vehicle_id, make, model, year, vin, color, price, status)
VALUES 
    ('vehicle-001', 'Toyota', 'Camry', 2023, 'ABC123456789XYZ01', 'Silver', 28999.99, 'available'),
    ('vehicle-002', 'Honda', 'Civic', 2023, 'DEF123456789XYZ02', 'Blue', 24999.99, 'available'),
    ('vehicle-003', 'Ford', 'Mustang', 2023, 'GHI123456789XYZ03', 'Red', 42999.99, 'available'),
    ('vehicle-004', 'Chevrolet', 'Malibu', 2023, 'JKL123456789XYZ04', 'Black', 26999.99, 'available'),
    ('vehicle-005', 'Nissan', 'Altima', 2023, 'MNO123456789XYZ05', 'White', 25999.99, 'available'),
    ('vehicle-006', 'BMW', '3 Series', 2023, 'PQR123456789XYZ06', 'Gray', 45999.99, 'available'),
    ('vehicle-007', 'Mercedes', 'C-Class', 2023, 'STU123456789XYZ07', 'Black', 48999.99, 'available'),
    ('vehicle-008', 'Audi', 'A4', 2023, 'VWX123456789XYZ08', 'Blue', 46999.99, 'available'),
    ('vehicle-009', 'Lexus', 'ES', 2023, 'YZA123456789XYZ09', 'White', 44999.99, 'available'),
    ('vehicle-010', 'Hyundai', 'Sonata', 2023, 'BCD123456789XYZ10', 'Silver', 27999.99, 'available');

-- Insert Sales Leads
INSERT INTO sales_leads (lead_id, customer_id, sales_rep_id, vehicle_id, status, source, notes)
VALUES 
    ('lead-001', 'customer-001', 'sales-001', 'vehicle-003', 'qualified', 'website', 'Interested in the Mustang, prefers financing'),
    ('lead-002', 'customer-002', 'sales-002', 'vehicle-007', 'contacted', 'referral', 'Looking for luxury sedan, considering Mercedes or BMW'),
    ('lead-003', 'customer-003', 'sales-001', 'vehicle-005', 'new', 'walk-in', 'Needs family car, budget-conscious');

-- Insert Test Drives
INSERT INTO test_drives (test_drive_id, lead_id, scheduled_date, status, feedback)
VALUES 
    ('test-drive-001', 'lead-001', '2023-08-20 14:00:00', 'completed', 'Customer loved the power and handling of the Mustang'),
    ('test-drive-002', 'lead-002', '2023-08-22 10:30:00', 'scheduled', NULL);

-- Insert Parts
INSERT INTO parts (part_id, part_number, name, description, category, cost_price, selling_price, reorder_level)
VALUES 
    ('part-001', 'OIL-5W30-1', 'Synthetic Oil 5W-30', 'Premium synthetic engine oil', 'Fluids', 25.00, 39.99, 20),
    ('part-002', 'FILTER-OIL-1', 'Oil Filter', 'Standard oil filter for most vehicles', 'Filters', 5.00, 12.99, 30),
    ('part-003', 'BRAKE-PAD-F1', 'Front Brake Pads', 'High-performance front brake pads', 'Brakes', 45.00, 89.99, 15),
    ('part-004', 'BRAKE-PAD-R1', 'Rear Brake Pads', 'High-performance rear brake pads', 'Brakes', 40.00, 79.99, 15),
    ('part-005', 'BATTERY-STD', 'Standard Battery', '12V standard car battery', 'Electrical', 75.00, 129.99, 10),
    ('part-006', 'WIPER-BLADE', 'Wiper Blades', 'All-weather wiper blades', 'Exterior', 15.00, 29.99, 25),
    ('part-007', 'AIR-FILTER-1', 'Air Filter', 'Engine air filter', 'Filters', 10.00, 19.99, 30),
    ('part-008', 'SPARK-PLUG-1', 'Spark Plugs', 'Standard spark plugs', 'Ignition', 5.00, 9.99, 40),
    ('part-009', 'TIRE-ALL-SEASON', 'All-Season Tire', '205/55R16 all-season tire', 'Tires', 80.00, 149.99, 16),
    ('part-010', 'COOLANT-1GAL', 'Engine Coolant', 'Pre-mixed engine coolant/antifreeze', 'Fluids', 12.00, 24.99, 20);

-- Insert Inventory
INSERT INTO inventory (inventory_id, part_id, quantity, location, last_restock_date)
VALUES 
    ('inv-001', 'part-001', 45, 'Shelf A1', '2023-07-15'),
    ('inv-002', 'part-002', 65, 'Shelf A2', '2023-07-15'),
    ('inv-003', 'part-003', 25, 'Shelf B1', '2023-07-20'),
    ('inv-004', 'part-004', 25, 'Shelf B2', '2023-07-20'),
    ('inv-005', 'part-005', 15, 'Shelf C1', '2023-07-25'),
    ('inv-006', 'part-006', 40, 'Shelf D1', '2023-07-15'),
    ('inv-007', 'part-007', 50, 'Shelf A3', '2023-07-15'),
    ('inv-008', 'part-008', 100, 'Shelf E1', '2023-07-10'),
    ('inv-009', 'part-009', 24, 'Tire Rack 1', '2023-07-05'),
    ('inv-010', 'part-010', 30, 'Shelf F1', '2023-07-15');

-- Insert Vehicle Details
INSERT INTO vehicle_details (detail_id, vehicle_id, mileage, description, features, specifications, image_url)
VALUES
    ('detail-001', 'vehicle-001', 5, 'The Toyota Camry is a reliable and fuel-efficient sedan with modern features.', '["Bluetooth", "Backup Camera", "Lane Departure Warning", "Adaptive Cruise Control"]', '{"engine": "2.5L 4-Cylinder", "transmission": "8-Speed Automatic", "drivetrain": "FWD", "fuel_economy": "28 city / 39 highway"}', 'https://example.com/images/toyota-camry.jpg'),
    ('detail-002', 'vehicle-002', 8, 'The Honda Civic is a compact car known for reliability and efficiency.', '["Apple CarPlay", "Android Auto", "Bluetooth", "Backup Camera"]', '{"engine": "2.0L 4-Cylinder", "transmission": "CVT", "drivetrain": "FWD", "fuel_economy": "30 city / 38 highway"}', 'https://example.com/images/honda-civic.jpg'),
    ('detail-003', 'vehicle-003', 12, 'The Ford Mustang is an iconic American muscle car with powerful performance.', '["Leather Seats", "Premium Sound System", "Backup Camera", "Navigation"]', '{"engine": "5.0L V8", "transmission": "6-Speed Manual", "drivetrain": "RWD", "fuel_economy": "15 city / 24 highway"}', 'https://example.com/images/ford-mustang.jpg'),
    ('detail-004', 'vehicle-004', 7, 'The Chevrolet Malibu is a midsize sedan with a comfortable interior.', '["Bluetooth", "Backup Camera", "Apple CarPlay", "Android Auto"]', '{"engine": "1.5L Turbo 4-Cylinder", "transmission": "CVT", "drivetrain": "FWD", "fuel_economy": "29 city / 36 highway"}', 'https://example.com/images/chevrolet-malibu.jpg'),
    ('detail-005', 'vehicle-005', 9, 'The Nissan Altima offers a comfortable ride with good fuel economy.', '["Bluetooth", "Backup Camera", "Blind Spot Warning", "Lane Departure Warning"]', '{"engine": "2.5L 4-Cylinder", "transmission": "CVT", "drivetrain": "FWD", "fuel_economy": "28 city / 39 highway"}', 'https://example.com/images/nissan-altima.jpg'),
    ('detail-006', 'vehicle-006', 3, 'The BMW 3 Series is a luxury compact sedan with sporty handling.', '["Leather Seats", "Premium Sound System", "Navigation", "Sunroof"]', '{"engine": "2.0L Turbo 4-Cylinder", "transmission": "8-Speed Automatic", "drivetrain": "RWD", "fuel_economy": "26 city / 36 highway"}', 'https://example.com/images/bmw-3series.jpg'),
    ('detail-007', 'vehicle-007', 4, 'The Mercedes C-Class is a luxury compact sedan with elegant styling.', '["Leather Seats", "Premium Sound System", "Navigation", "Sunroof"]', '{"engine": "2.0L Turbo 4-Cylinder", "transmission": "9-Speed Automatic", "drivetrain": "RWD", "fuel_economy": "25 city / 35 highway"}', 'https://example.com/images/mercedes-cclass.jpg'),
    ('detail-008', 'vehicle-008', 6, 'The Audi A4 is a luxury compact sedan with advanced technology.', '["Leather Seats", "Premium Sound System", "Navigation", "Sunroof"]', '{"engine": "2.0L Turbo 4-Cylinder", "transmission": "7-Speed Dual-Clutch", "drivetrain": "AWD", "fuel_economy": "24 city / 31 highway"}', 'https://example.com/images/audi-a4.jpg'),
    ('detail-009', 'vehicle-009', 2, 'The Lexus ES is a luxury midsize sedan with a smooth ride.', '["Leather Seats", "Premium Sound System", "Navigation", "Sunroof"]', '{"engine": "3.5L V6", "transmission": "8-Speed Automatic", "drivetrain": "FWD", "fuel_economy": "22 city / 32 highway"}', 'https://example.com/images/lexus-es.jpg'),
    ('detail-010', 'vehicle-010', 10, 'The Hyundai Sonata is a midsize sedan with modern styling.', '["Bluetooth", "Backup Camera", "Apple CarPlay", "Android Auto"]', '{"engine": "2.5L 4-Cylinder", "transmission": "8-Speed Automatic", "drivetrain": "FWD", "fuel_economy": "28 city / 38 highway"}', 'https://example.com/images/hyundai-sonata.jpg');

-- Insert Vehicle Images
INSERT INTO vehicle_images (image_id, vehicle_id, image_url, display_order, is_primary)
VALUES
    ('image-001', 'vehicle-001', 'https://example.com/images/toyota-camry-front.jpg', 1, 1),
    ('image-002', 'vehicle-001', 'https://example.com/images/toyota-camry-side.jpg', 2, 0),
    ('image-003', 'vehicle-001', 'https://example.com/images/toyota-camry-interior.jpg', 3, 0),
    ('image-004', 'vehicle-002', 'https://example.com/images/honda-civic-front.jpg', 1, 1),
    ('image-005', 'vehicle-002', 'https://example.com/images/honda-civic-side.jpg', 2, 0),
    ('image-006', 'vehicle-002', 'https://example.com/images/honda-civic-interior.jpg', 3, 0),
    ('image-007', 'vehicle-003', 'https://example.com/images/ford-mustang-front.jpg', 1, 1),
    ('image-008', 'vehicle-003', 'https://example.com/images/ford-mustang-side.jpg', 2, 0),
    ('image-009', 'vehicle-003', 'https://example.com/images/ford-mustang-interior.jpg', 3, 0);

-- Insert Suppliers
INSERT INTO suppliers (supplier_id, name, contact_person, email, phone, address, city, state, postal_code, country)
VALUES 
    ('supplier-001', 'AutoParts Wholesale', 'James Wilson', 'jwilson@autoparts.com', '555-111-2222', '100 Supply Dr', 'Chicago', 'IL', '60601', 'USA'),
    ('supplier-002', 'Premium Car Parts', 'Maria Garcia', 'mgarcia@premiumparts.com', '555-222-3333', '200 Vendor Ave', 'Detroit', 'MI', '48201', 'USA'),
    ('supplier-003', 'Global Auto Supplies', 'Robert Chen', 'rchen@globalauto.com', '555-333-4444', '300 International Blvd', 'Atlanta', 'GA', '30301', 'USA');