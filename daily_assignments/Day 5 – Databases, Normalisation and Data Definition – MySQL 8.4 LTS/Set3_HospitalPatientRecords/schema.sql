CREATE DATABASE IF NOT EXISTS hospital_records_db;
USE hospital_records_db;

CREATE TABLE departments (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(80) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE doctors (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    doctor_name VARCHAR(100) NOT NULL,
    department_id INT NOT NULL,
    CONSTRAINT fk_doc_dept FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    address VARCHAR(200) NOT NULL,
    phone VARCHAR(20) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE visits (
    visit_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    visit_date DATE NOT NULL,
    diagnosis VARCHAR(150) NOT NULL,
    prescription VARCHAR(200) NOT NULL,
    CONSTRAINT chk_valid_visit_date CHECK (visit_date >= '2020-01-01'),
    CONSTRAINT fk_visit_patient FOREIGN KEY (patient_id)
        REFERENCES patients(patient_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_visit_doctor FOREIGN KEY (doctor_id)
        REFERENCES doctors(doctor_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE billing (
    bill_id INT AUTO_INCREMENT PRIMARY KEY,
    visit_id INT NOT NULL UNIQUE,
    bill_amount DECIMAL(10, 2) NOT NULL,
    bill_status VARCHAR(20) NOT NULL DEFAULT 'OPEN',
    CONSTRAINT chk_bill_non_neg CHECK (bill_amount >= 0),
    CONSTRAINT fk_bill_visit FOREIGN KEY (visit_id)
        REFERENCES visits(visit_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE DATABASE temp_hospital_demo;
USE temp_hospital_demo;
CREATE TABLE temp_visits (id INT PRIMARY KEY);
RENAME TABLE temp_visits TO archived_visits;
DROP DATABASE temp_hospital_demo;
CREATE DATABASE temp_hospital_demo;
DROP DATABASE temp_hospital_demo;

USE hospital_records_db;

/*
output
Created hospital_records_db with 5 InnoDB tables: departments, doctors, patients, visits, billing.
Constraints enforced: valid visit_date (>= '2020-01-01'), bill_amount >= 0, DEFAULT 'OPEN' status.
Lifecycle test: temp_hospital_demo created, temp_visits renamed to archived_visits, dropped, and recreated cleanly.

we created five normalized tables for departments doctors patients visits and billing
we added check constraints for visit dates and non negative bills plus open default status
we also tested create rename and drop database lifecycle commands on a sample schema
*/
