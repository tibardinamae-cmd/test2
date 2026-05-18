-- ============================================
-- TAKOYAKI HOUSE POS - DATABASE SCHEMA
-- Run this in MySQL Workbench or Aiven Console
-- ============================================

CREATE DATABASE IF NOT EXISTS takoyaki_house;
USE takoyaki_house;

-- Users Table (Login)
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role ENUM('admin', 'user') DEFAULT 'user',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Menu Items Table
CREATE TABLE IF NOT EXISTS menu_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    category VARCHAR(50) NOT NULL,
    image VARCHAR(10) NOT NULL,
    photo TEXT,
    available BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Orders Table
CREATE TABLE IF NOT EXISTS orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_code VARCHAR(50) UNIQUE NOT NULL,
    user_id INT,
    total DECIMAL(10,2) NOT NULL,
    status ENUM('pending', 'preparing', 'completed', 'cancelled', 'refunded') DEFAULT 'pending',
    payment_method ENUM('cash', 'gcash') NOT NULL,
    reference_code VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL
);

-- Order Items Table
CREATE TABLE IF NOT EXISTS order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    menu_item_id INT NOT NULL,
    item_name VARCHAR(150) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    quantity INT NOT NULL DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (menu_item_id) REFERENCES menu_items(id) ON DELETE RESTRICT
);

-- Inventory Table
CREATE TABLE IF NOT EXISTS inventory (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    quantity DECIMAL(10,2) NOT NULL DEFAULT 0,
    unit VARCHAR(20) NOT NULL,
    min_stock DECIMAL(10,2) NOT NULL DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Refunds Table
CREATE TABLE IF NOT EXISTS refunds (
    id INT AUTO_INCREMENT PRIMARY KEY,
    refund_code VARCHAR(50) UNIQUE NOT NULL,
    order_id INT NOT NULL,
    user_id INT NOT NULL,
    user_name VARCHAR(100) NOT NULL,
    reason TEXT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    status ENUM('pending', 'approved', 'rejected') DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Insert Default Users
INSERT INTO users (name, email, password, role) VALUES
('Admin', 'admin@takoyaki.com', 'admin123', 'admin'),
('Juan Customer', 'juan@email.com', 'user123', 'user');

-- Insert Default Menu Items
INSERT INTO menu_items (name, price, category, image, photo, available) VALUES
('Classic Takoyaki (6 pcs)', 89.00, 'Takoyaki', 'CT', 'https://images.unsplash.com/photo-1578028078261-d7ef2b436089?w=400&h=300&fit=crop', TRUE),
('Classic Takoyaki (12 pcs)', 159.00, 'Takoyaki', 'CT', 'https://images.unsplash.com/photo-1578028078261-d7ef2b436089?w=400&h=300&fit=crop', TRUE),
('Cheesy Takoyaki', 99.00, 'Takoyaki', 'CH', 'https://images.unsplash.com/photo-1615361200141-f45040f367be?w=400&h=300&fit=crop', TRUE),
('Spicy Takoyaki', 95.00, 'Takoyaki', 'SP', 'https://images.unsplash.com/photo-1604908176997-125f25cc6f3d?w=400&h=300&fit=crop', TRUE),
('Combo A', 149.00, 'Combo', 'CA', 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=400&h=300&fit=crop', TRUE),
('Combo B', 219.00, 'Combo', 'CB', 'https://images.unsplash.com/photo-1414235077428-338989a2e8c0?w=400&h=300&fit=crop', TRUE),
('French Fries', 59.00, 'Sides', 'FF', 'https://images.unsplash.com/photo-1573080496219-bb080dd4f877?w=400&h=300&fit=crop', TRUE),
('Iced Tea', 29.00, 'Drinks', 'IT', 'https://images.unsplash.com/photo-1556679343-c7306c1976bc?w=400&h=300&fit=crop', TRUE),
('Softdrinks', 25.00, 'Drinks', 'SD', 'https://images.unsplash.com/photo-1622483767028-3f66f32aef97?w=400&h=300&fit=crop', TRUE);

-- Insert Default Inventory
INSERT INTO inventory (name, category, quantity, unit, min_stock) VALUES
('Takoyaki Flour', 'Ingredients', 15.00, 'kg', 5.00),
('Octopus', 'Ingredients', 8.00, 'kg', 3.00),
('Eggs', 'Ingredients', 48.00, 'pcs', 20.00),
('Takoyaki Sauce', 'Sauces', 12.00, 'bottles', 4.00),
('Cooking Oil', 'Essentials', 20.00, 'liters', 5.00);
