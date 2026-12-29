USE hospital_records_db;

INSERT INTO departments (department_name) VALUES
('Cardiology'), ('Orthopedics'), ('Neurology'), ('Pediatrics'), ('Dermatology'),
('ENT'), ('Ophthalmology'), ('General Medicine'), ('Oncology'), ('Gastroenterology');

INSERT INTO doctors (doctor_name, department_id) VALUES
('Dr. Arvind Nair', 1), ('Dr. Kavya Iyer', 2),
('Dr. Manoj Rao', 3), ('Dr. Sneha Menon', 4),
('Dr. Vivek Kulkarni', 5), ('Dr. Pooja Joshi', 6),
('Dr. Sanjay Gupta', 7), ('Dr. Ritu Sharma', 8),
('Dr. Vikram Das', 9), ('Dr. Neha Verma', 10);

INSERT INTO patients (patient_name, address, phone) VALUES
('Aarav Patel', '10 Gandhi St, Chennai', '9700000001'),
('Meera Reddy', '22 MG Rd, Bengaluru', '9700000002'),
('Rohan Deshmukh', '34 FC Rd, Pune', '9700000003'),
('Ananya Sen', '48 Park St, Kolkata', '9700000004'),
('Karthik Krishnan', '55 Anna Salai, Chennai', '9700000005'),
('Divya Pillai', '61 Kaloor, Kochi', '9700000006'),
('Siddharth Jain', '73 MI Rd, Jaipur', '9700000007'),
('Priya Mehta', '84 Juhu, Mumbai', '9700000008'),
('Arjun Verma', '92 Saket, Delhi', '9700000009'),
('Isha Kapoor', '105 Jubilee Hills, Hyderabad', '9700000010');

INSERT INTO visits (patient_id, doctor_id, visit_date, diagnosis, prescription) VALUES
(1, 1, '2026-11-05', 'Mild Hypertension', 'Amlodipine 5mg'),
(2, 2, '2026-11-12', 'Knee Sprain', 'Ibuprofen 400mg'),
(3, 3, '2026-11-18', 'Migraine', 'Sumatriptan 50mg'),
(4, 4, '2026-12-01', 'Seasonal Fever', 'Paracetamol 500mg'),
(5, 1, '2026-12-04', 'Chest Checkup', 'Atorvastatin 10mg'),
(6, 5, '2026-12-08', 'Skin Allergy', 'Cetirizine 10mg'),
(7, 6, '2026-12-10', 'Sinusitis', 'Nasal Spray'),
(8, 7, '2026-12-14', 'Eye Strain', 'Lubricant Drops'),
(9, 8, '2026-12-16', 'Viral Cold', 'Vitamin C + Rest'),
(10, 10, '2026-12-18', 'Gastritis', 'Pantoprazole 40mg');

INSERT INTO billing (visit_id, bill_amount, bill_status) VALUES
(1, 1500.00, 'PAID'), (2, 1200.00, 'OPEN'), (3, 1800.00, 'OPEN'),
(4, 750.00, 'PAID'), (5, 2200.00, 'OPEN'), (6, 900.00, 'PAID'),
(7, 1100.00, 'OPEN'), (8, 800.00, 'PAID'), (9, 600.00, 'OPEN'),
(10, 1300.00, 'OPEN');

UPDATE billing SET bill_status = 'PAID' WHERE visit_id = 2;
DELETE FROM billing WHERE visit_id = 10;
DELETE FROM visits WHERE visit_id = 10;

SELECT p.patient_name, v.visit_date, v.diagnosis
FROM visits v
JOIN patients p ON v.patient_id = p.patient_id
WHERE v.visit_date BETWEEN '2026-12-01' AND '2026-12-31'
ORDER BY v.visit_date;

SELECT d.doctor_name, dep.department_name
FROM doctors d
JOIN departments dep ON d.department_id = dep.department_id
WHERE dep.department_name = 'Cardiology';

/*
output
Inserted 10 rows each in departments, doctors, patients, visits, billing.
Updated visit_id = 2 bill_status to PAID; deleted sample visit_id = 10.
Patients visited in December 2026 (6 visits returned): Ananya Sen (2026-12-01) through Arjun Verma (2026-12-16).
Doctors in Cardiology: Dr. Arvind Nair.

we inserted 10 sample rows in all five tables and verified update and delete operations
we retrieved all patients who visited in december 2026 using a join and date range filter
we also listed doctors filtered by department name cleanly
*/
