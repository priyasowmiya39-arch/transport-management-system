-- Transport Management System - Schema

CREATE DATABASE IF NOT EXISTS transport_mgmt;
USE transport_mgmt;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    role ENUM('admin', 'user') DEFAULT 'user',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE vehicles (
    id INT AUTO_INCREMENT PRIMARY KEY,
    vehicle_number VARCHAR(50) UNIQUE NOT NULL,
    type ENUM('bus', 'train', 'metro', 'cab', 'auto', 'bike', 'ferry') NOT NULL,
    capacity INT NOT NULL,
    model VARCHAR(100),
    status ENUM('active', 'maintenance', 'retired') DEFAULT 'active',
    ac BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE drivers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    license_number VARCHAR(50) UNIQUE NOT NULL,
    phone VARCHAR(20) NOT NULL,
    email VARCHAR(150),
    vehicle_id INT,
    status ENUM('available', 'on_trip', 'off_duty') DEFAULT 'available',
    rating DECIMAL(3,2) DEFAULT 5.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (vehicle_id) REFERENCES vehicles(id)
);

CREATE TABLE routes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    route_name VARCHAR(150) NOT NULL,
    origin VARCHAR(100) NOT NULL,
    destination VARCHAR(100) NOT NULL,
    distance_km DECIMAL(8,2) NOT NULL,
    transport_type ENUM('bus', 'train', 'metro', 'cab', 'auto', 'bike', 'ferry') NOT NULL,
    base_fare DECIMAL(10,2) NOT NULL,
    duration_minutes INT NOT NULL,
    is_ac BOOLEAN DEFAULT FALSE,
    status ENUM('active', 'suspended') DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE trips (
    id INT AUTO_INCREMENT PRIMARY KEY,
    route_id INT NOT NULL,
    vehicle_id INT NOT NULL,
    driver_id INT,
    departure_time DATETIME NOT NULL,
    arrival_time DATETIME NOT NULL,
    available_seats INT NOT NULL,
    fare DECIMAL(10,2) NOT NULL,
    status ENUM('scheduled', 'in_progress', 'completed', 'cancelled') DEFAULT 'scheduled',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (route_id) REFERENCES routes(id),
    FOREIGN KEY (vehicle_id) REFERENCES vehicles(id),
    FOREIGN KEY (driver_id) REFERENCES drivers(id)
);

CREATE TABLE bookings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    trip_id INT NOT NULL,
    seats_booked INT NOT NULL DEFAULT 1,
    total_fare DECIMAL(10,2) NOT NULL,
    status ENUM('confirmed', 'cancelled', 'completed', 'pending') DEFAULT 'pending',
    payment_method ENUM('cash', 'upi', 'card', 'wallet') DEFAULT 'cash',
    payment_status ENUM('paid', 'unpaid', 'refunded') DEFAULT 'unpaid',
    booking_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (trip_id) REFERENCES trips(id)
);

CREATE TABLE transport_recommendations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    transport_type ENUM('bus', 'train', 'metro', 'cab', 'auto', 'bike', 'ferry') NOT NULL,
    suitable_for_distance VARCHAR(50),
    cost_level ENUM('low', 'medium', 'high') NOT NULL,
    comfort_level ENUM('basic', 'moderate', 'premium') NOT NULL,
    eco_friendly BOOLEAN DEFAULT FALSE,
    suitable_luggage ENUM('none', 'light', 'heavy') DEFAULT 'light',
    weather_dependent BOOLEAN DEFAULT FALSE,
    description TEXT,
    icon VARCHAR(50)
);