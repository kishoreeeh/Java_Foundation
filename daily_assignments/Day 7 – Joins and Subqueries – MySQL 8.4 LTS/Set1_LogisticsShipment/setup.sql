CREATE DATABASE IF NOT EXISTS logistics_db;
USE logistics_db;

CREATE TABLE hubs (
    hub_id INT AUTO_INCREMENT PRIMARY KEY,
    hub_name VARCHAR(60) NOT NULL,
    city VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE carriers (
    carrier_id INT AUTO_INCREMENT PRIMARY KEY,
    carrier_name VARCHAR(60) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(80) NOT NULL,
    city VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE employees (
    emp_id INT AUTO_INCREMENT PRIMARY KEY,
    emp_name VARCHAR(80) NOT NULL,
    manager_id INT NULL,
    hub_id INT NOT NULL,
    FOREIGN KEY (manager_id) REFERENCES employees(emp_id),
    FOREIGN KEY (hub_id) REFERENCES hubs(hub_id)
) ENGINE=InnoDB;

CREATE TABLE shipments (
    shipment_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    hub_id INT NOT NULL,
    carrier_id INT NOT NULL,
    shipping_cost DECIMAL(10, 2) NOT NULL,
    expected_days INT NOT NULL,
    actual_days INT NOT NULL,
    status VARCHAR(20) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (hub_id) REFERENCES hubs(hub_id),
    FOREIGN KEY (carrier_id) REFERENCES carriers(carrier_id)
) ENGINE=InnoDB;

CREATE TABLE delivery_events (
    event_id INT AUTO_INCREMENT PRIMARY KEY,
    shipment_id INT NOT NULL,
    event_type VARCHAR(40) NOT NULL,
    event_date DATE NOT NULL,
    FOREIGN KEY (shipment_id) REFERENCES shipments(shipment_id)
) ENGINE=InnoDB;

INSERT INTO hubs (hub_name, city) VALUES
('Hub-Chennai', 'Chennai'),
('Hub-Mumbai', 'Mumbai'),
('Hub-Kolkata', 'Kolkata');

INSERT INTO carriers (carrier_name) VALUES
('BlueDart'), ('Delhivery'), ('FedEx');

INSERT INTO customers (customer_name, city) VALUES
('Aarav', 'Chennai'), ('Priya', 'Mumbai'), ('Rohan', 'Delhi'), ('Meera', 'Pune');

INSERT INTO employees (emp_name, manager_id, hub_id) VALUES
('Vikram', NULL, 1),
('Ananya', 1, 1),
('Karthik', 1, 2),
('Sneha', 3, 2);

INSERT INTO shipments (customer_id, hub_id, carrier_id, shipping_cost, expected_days, actual_days, status) VALUES
(1, 1, 1, 1200.00, 3, 6, 'DELIVERED'),
(1, 2, 2, 950.00, 4, 8, 'DELIVERED'),
(1, 3, 3, 1500.00, 3, 3, 'DELIVERED'),
(2, 1, 2, 1800.00, 2, 5, 'DELIVERED'),
(2, 1, 1, 800.00, 3, 3, 'DELIVERED'),
(3, 2, 3, 1400.00, 4, 4, 'IN_TRANSIT'),
(3, 2, 1, 700.00, 3, 7, 'DELIVERED');

INSERT INTO delivery_events (shipment_id, event_type, event_date) VALUES
(1, 'PICKED_UP', '2026-12-01'),
(1, 'DELAYED', '2026-12-05'),
(2, 'DELAYED', '2026-12-06'),
(4, 'DELIVERED', '2026-12-07');

/*
output
Setup complete: 3 hubs, 3 carriers, 4 customers, 4 employees, 7 shipments, 4 delivery_events.

we created the logistics schema and seeded shipments across hubs carriers customers and employees
aarav shipped to all three hubs and different shipping costs let us test second highest cost per hub
*/
