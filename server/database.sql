-- Vanguard Logistics Database Schema
-- Create database
CREATE DATABASE IF NOT EXISTS vanguard_logistics;
USE vanguard_logistics;

-- Users table for authentication
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role ENUM('admin', 'user', 'manager') DEFAULT 'user',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_email (email),
    INDEX idx_role (role)
);

-- Contact submissions table
CREATE TABLE contact_submissions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    phone VARCHAR(50),
    company VARCHAR(255),
    service VARCHAR(100),
    message TEXT NOT NULL,
    status ENUM('new', 'in_progress', 'completed', 'archived') DEFAULT 'new',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_email (email),
    INDEX idx_status (status),
    INDEX idx_created_at (created_at)
);

-- Services table
CREATE TABLE services (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    icon VARCHAR(100),
    color VARCHAR(7),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_is_active (is_active)
);

-- Job postings table
CREATE TABLE job_postings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    department VARCHAR(100) NOT NULL,
    location VARCHAR(255) NOT NULL,
    type ENUM('full_time', 'part_time', 'contract', 'internship') NOT NULL,
    description TEXT NOT NULL,
    requirements TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_department (department),
    INDEX idx_location (location),
    INDEX idx_type (type),
    INDEX idx_is_active (is_active)
);

-- Calendar events table
CREATE TABLE calendar_events (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    event_date DATE NOT NULL,
    event_time TIME,
    event_type ENUM('meeting', 'presentation', 'training', 'review', 'other') NOT NULL,
    created_by INT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (created_by) REFERENCES users(id) ON DELETE SET NULL,
    INDEX idx_event_date (event_date),
    INDEX idx_event_type (event_type),
    INDEX idx_is_active (is_active)
);

-- Insert sample data

-- Sample users (password: password123)
INSERT INTO users (name, email, password, role) VALUES
('Admin User', 'admin@vanguardlogistics.com', '$2a$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4J/HS.iK2O', 'admin'),
('John Manager', 'manager@vanguardlogistics.com', '$2a$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4J/HS.iK2O', 'manager'),
('Jane User', 'user@vanguardlogistics.com', '$2a$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4J/HS.iK2O', 'user');

-- Sample services
INSERT INTO services (name, description, icon, color) VALUES
('LCL Consolidation', 'Less than Container Load consolidation services for cost-effective shipping of smaller cargo volumes.', 'fas fa-boxes', '#3b82f6'),
('FCL Shipping', 'Full Container Load shipping solutions for large volume cargo with dedicated container service.', 'fas fa-ship', '#1e40af'),
('Air Freight', 'Express air freight services for time-sensitive shipments with global network coverage.', 'fas fa-plane', '#f97316'),
('Warehousing', 'Strategic warehousing and distribution solutions with advanced inventory management systems.', 'fas fa-warehouse', '#059669'),
('Customs Clearance', 'Expert customs clearance services ensuring smooth international trade compliance.', 'fas fa-passport', '#7c3aed'),
('Supply Chain Management', 'End-to-end supply chain optimization with real-time tracking and analytics.', 'fas fa-network-wired', '#dc2626');

-- Sample job postings
INSERT INTO job_postings (title, department, location, type, description, requirements) VALUES
('Senior Logistics Coordinator', 'Operations', 'Global City, GC', 'full_time', 'Lead logistics operations and coordinate with international partners to ensure smooth cargo movement.', '5+ years in logistics coordination, Experience with international shipping, Strong communication skills, Bachelor\'s degree in Supply Chain or related field'),
('Supply Chain Analyst', 'Analytics', 'Remote', 'full_time', 'Analyze supply chain data to optimize routes, reduce costs, and improve efficiency.', '3+ years in supply chain analysis, Proficiency in data analysis tools, Experience with logistics software, Master\'s degree preferred'),
('Customer Success Manager', 'Customer Service', 'Global City, GC', 'full_time', 'Build and maintain relationships with key clients, ensuring their satisfaction and success.', '4+ years in customer success, Experience in logistics industry, Excellent problem-solving skills, Bachelor\'s degree required'),
('Software Developer', 'Technology', 'Remote', 'full_time', 'Develop and maintain logistics software solutions to improve operational efficiency.', '3+ years in software development, Experience with Angular, Node.js, Knowledge of logistics systems, Bachelor\'s degree in Computer Science');

-- Sample calendar events
INSERT INTO calendar_events (title, description, event_date, event_time, event_type, created_by) VALUES
('Team Meeting', 'Weekly team sync and project updates', '2024-01-15', '10:00:00', 'meeting', 1),
('Client Presentation', 'Present logistics solutions to major client', '2024-01-18', '14:00:00', 'presentation', 2),
('Training Session', 'New software training for operations team', '2024-01-20', '09:00:00', 'training', 1),
('Shipment Review', 'Monthly shipment performance review', '2024-01-22', '11:00:00', 'review', 2);

-- Sample contact submissions
INSERT INTO contact_submissions (name, email, phone, company, service, message) VALUES
('John Smith', 'john.smith@example.com', '+1-555-123-4567', 'ABC Company', 'FCL Shipping', 'Interested in shipping a full container from China to the US. Please provide a quote.'),
('Sarah Johnson', 'sarah.johnson@example.com', '+1-555-987-6543', 'XYZ Corp', 'Air Freight', 'Need urgent air freight service for time-sensitive electronics shipment.'),
('Mike Wilson', 'mike.wilson@example.com', '+1-555-456-7890', 'Global Industries', 'Customs Clearance', 'Looking for customs clearance services for our import operations.');

-- Create views for common queries
CREATE VIEW active_jobs AS
SELECT * FROM job_postings WHERE is_active = TRUE ORDER BY created_at DESC;

CREATE VIEW upcoming_events AS
SELECT * FROM calendar_events 
WHERE event_date >= CURDATE() AND is_active = TRUE 
ORDER BY event_date, event_time;

CREATE VIEW recent_contacts AS
SELECT * FROM contact_submissions 
ORDER BY created_at DESC 
LIMIT 50;
