USE bed_capacity_db;

INSERT INTO admissions (ward_id, patient_name, admit_date, status) VALUES
(1, 'Rohan', '2026-12-30', 'ADMITTED'),
(1, 'Meera', '2026-12-30', 'ADMITTED');

SELECT ward_id, ward_name, total_beds, occupied_beds FROM wards WHERE ward_id = 1;
SELECT * FROM admissions;

INSERT INTO admissions (ward_id, patient_name, admit_date, status)
VALUES (1, 'Rohan', '2026-12-30', 'ADMITTED');

UPDATE admissions SET status = 'DISCHARGED' WHERE patient_name = 'Rohan';
DELETE FROM admissions WHERE patient_name = 'Rohan';

SELECT ward_id, total_beds, occupied_beds FROM wards WHERE ward_id = 1;
SELECT * FROM admission_audit ORDER BY audit_id;

/*
output
Multi-row INSERT (Rohan + Meera into ICU-East with 1 free bed):
  Row 1 (Rohan) passes BEFORE INSERT (2 < 3) and AFTER INSERT raises occupied_beds to 3.
  Row 2 (Meera) fails BEFORE INSERT (3 >= 3): ERROR 1644 (45000): Admission rejected: ward is already at full bed capacity.
  InnoDB rolls back the entire multi-row INSERT -> neither Rohan nor Meera is inserted, occupied_beds stays at 2!
Single-row INSERT (Rohan) -> succeeds (occupied_beds = 3), UPDATE to DISCHARGED -> occupied_beds = 2, DELETE -> logs 3 audit rows.

we tested a two row insert into a ward with only one free bed left
when the second row failed the capacity check innodb rolled back the entire insert statement atomically
we then verified single row insert discharge update and delete all log cleanly in admission audit
*/
