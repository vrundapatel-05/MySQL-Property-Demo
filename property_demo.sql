-- 1. Create and select database
CREATE DATABASE property_demo;
USE property_demo;

-- 2. Create properties table
CREATE TABLE properties (
    property_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    location VARCHAR(100) NOT NULL,
    property_type VARCHAR(50),
    bedrooms INT,
    price BIGINT
);

-- 3. Insert Australian dummy data
INSERT INTO properties
(title, location, property_type, bedrooms, price)
VALUES
('Modern Apartment', 'Sydney', 'Apartment', 2, 750000),
('Luxury Family Home', 'Melbourne', 'House', 4, 1200000),
('Coastal Villa', 'Gold Coast', 'Villa', 3, 950000),
('Affordable Apartment', 'Brisbane', 'Apartment', 2, 480000),
('Spacious Family House', 'Perth', 'House', 4, 820000),
('City View Apartment', 'Sydney', 'Apartment', 3, 980000);

-- 4. View all properties
SELECT * FROM properties;

-- 5. Test property search
SELECT * FROM properties
WHERE location = 'Sydney'
AND price <= 800000;