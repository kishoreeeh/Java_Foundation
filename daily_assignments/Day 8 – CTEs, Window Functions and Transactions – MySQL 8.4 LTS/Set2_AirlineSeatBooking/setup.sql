CREATE DATABASE IF NOT EXISTS airline_booking_db;
USE airline_booking_db;

CREATE TABLE seats (
    seat_id INT AUTO_INCREMENT PRIMARY KEY,
    flight_code VARCHAR(15) NOT NULL,
    seat_no VARCHAR(10) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'AVAILABLE',
    UNIQUE KEY uq_flight_seat (flight_code, seat_no)
) ENGINE=InnoDB;

CREATE TABLE bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    flight_code VARCHAR(15) NOT NULL,
    seat_no VARCHAR(10) NOT NULL,
    passenger_name VARCHAR(80) NOT NULL,
    fare DECIMAL(10, 2) NOT NULL,
    booked_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

INSERT INTO seats (flight_code, seat_no, status) VALUES
('AI-101', '12A', 'AVAILABLE'),
('AI-101', '12B', 'BOOKED'),
('AI-101', '12C', 'BOOKED'),
('AI-101', '14A', 'BOOKED'),
('AI-101', '14B', 'BOOKED'),
('AI-202', '10A', 'BOOKED'),
('AI-202', '10B', 'BOOKED'),
('AI-202', '10C', 'BOOKED');

INSERT INTO bookings (flight_code, seat_no, passenger_name, fare) VALUES
('AI-101', '12B', 'Aarav', 8500.00),
('AI-101', '12C', 'Priya', 7000.00),
('AI-101', '14A', 'Rohan', 7000.00),
('AI-101', '14B', 'Meera', 5200.00),
('AI-202', '10A', 'Karthik', 9200.00),
('AI-202', '10B', 'Divya', 6800.00),
('AI-202', '10C', 'Vikram', 5000.00);

/*
output
Setup complete: 8 seats (AI-101 12A is AVAILABLE) and 7 bookings (AI-101 has tied fares 7000.00 for Priya and Rohan).

we created innodb seats and bookings tables with a unique flight and seat constraint
we seeded tied fares on flight ai 101 so rank and dense rank differences show up clearly
*/
