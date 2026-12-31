CREATE DATABASE IF NOT EXISTS bed_capacity_db;
USE bed_capacity_db;

CREATE TABLE wards (
    ward_id INT PRIMARY KEY,
    ward_name VARCHAR(60) NOT NULL,
    total_beds INT NOT NULL,
    occupied_beds INT NOT NULL DEFAULT 0
) ENGINE=InnoDB;

CREATE TABLE admissions (
    admission_id INT AUTO_INCREMENT PRIMARY KEY,
    ward_id INT NOT NULL,
    patient_name VARCHAR(80) NOT NULL,
    admit_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'ADMITTED',
    FOREIGN KEY (ward_id) REFERENCES wards(ward_id)
) ENGINE=InnoDB;

CREATE TABLE admission_audit (
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    admission_id INT NOT NULL,
    action_type VARCHAR(10) NOT NULL,
    ward_id INT NOT NULL,
    patient_name VARCHAR(80) NOT NULL,
    changed_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

INSERT INTO wards VALUES
(1, 'ICU-East', 3, 2),
(2, 'General-North', 10, 4);

INSERT INTO admissions (ward_id, patient_name, admit_date, status) VALUES
(1, 'Aarav', '2026-12-28', 'ADMITTED'),
(1, 'Priya', '2026-12-29', 'ADMITTED');

/*
output
Setup complete: ICU-East has 2 of 3 beds occupied (1 bed free); General-North has 4 of 10 occupied.

we created innodb tables for wards admissions and admission audit history
icu east starts with two of three beds occupied so one more admission fits while a second exceeds capacity
*/
