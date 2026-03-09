CREATE DATABASE IF NOT EXISTS Flight_Reservation_System;
USE Flight_Reservation_System;
DROP TABLE IF EXISTS tickets;
DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS flights;
DROP TABLE IF EXISTS users;
-- Users table
CREATE TABLE users (
    user_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_email VARCHAR(255) NOT NULL UNIQUE,
    user_password VARCHAR(255) NOT NULL,
    user_role VARCHAR(20) NOT NULL CHECK (user_role IN ('ADMIN', 'USER')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_user_email (user_email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Flights table
CREATE TABLE flights (
    flightId BIGINT AUTO_INCREMENT PRIMARY KEY,
    flightNumber VARCHAR(50) NOT NULL UNIQUE,
    source VARCHAR(100) NOT NULL,
    destination VARCHAR(100) NOT NULL,
    departureTime VARCHAR(20) NOT NULL,
    arrivalTime VARCHAR(20) NOT NULL,
    capacity INT NOT NULL CHECK (capacity > 0),
    pricePerSeat DECIMAL(10, 2) NOT NULL CHECK (pricePerSeat > 0),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_flight_number (flightNumber),
    INDEX idx_route (source, destination)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Bookings table
CREATE TABLE bookings (
    booking_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    booking_date DATE NOT NULL,
    date_journey DATE NOT NULL,
    no_of_seats INT NOT NULL CHECK (no_of_seats > 0),
    total_price DECIMAL(10, 2) NOT NULL,
    booking_status VARCHAR(20) NOT NULL DEFAULT 'booked',
    flight_id BIGINT NOT NULL,
    user_id BIGINT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (flight_id) REFERENCES flights(flightId) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    INDEX idx_user_bookings (user_id),
    INDEX idx_flight_bookings (flight_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Tickets table
CREATE TABLE tickets (
    pnr_no BIGINT AUTO_INCREMENT PRIMARY KEY,
    passenger_name VARCHAR(255) NOT NULL,
    gender VARCHAR(10) NOT NULL CHECK (gender IN ('MALE', 'FEMALE', 'OTHER')),
    age INT NOT NULL CHECK (age > 0 AND age <= 150),
    date_of_journey DATE NOT NULL,
    seatNo VARCHAR(10) NOT NULL,
    booking_id BIGINT NOT NULL,
    ticket_status VARCHAR(20) NOT NULL DEFAULT 'booked',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id) ON DELETE CASCADE,
    INDEX idx_booking_tickets (booking_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Sample Data
INSERT INTO users (user_email, user_password, user_role) VALUES
('admin@flightbooking.com', 'admin123', 'ADMIN'),
('user@gmail.com', 'user1234', 'USER');

INSERT INTO flights (flightNumber, source, destination, departureTime, arrivalTime, capacity, pricePerSeat) VALUES
('AI101', 'Delhi', 'Mumbai', '06:00', '08:00', 180, 3500.00),
('AI201', 'Delhi', 'Bangalore', '07:30', '10:00', 200, 4500.00),
('AI301', 'Delhi', 'Kolkata', '08:00', '10:30', 150, 3800.00),
('AI401', 'Mumbai', 'Bangalore', '10:00', '11:30', 160, 3200.00)
