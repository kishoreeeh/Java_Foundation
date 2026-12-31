USE bed_capacity_db;

DELIMITER //

CREATE TRIGGER trg_admissions_before_insert
BEFORE INSERT ON admissions
FOR EACH ROW
BEGIN
    DECLARE v_total INT DEFAULT 0;
    DECLARE v_occupied INT DEFAULT 0;

    SELECT total_beds, occupied_beds
    INTO v_total, v_occupied
    FROM wards
    WHERE ward_id = NEW.ward_id
    FOR UPDATE;

    IF v_occupied >= v_total THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Admission rejected: ward is already at full bed capacity';
    END IF;
END //

CREATE TRIGGER trg_admissions_after_insert
AFTER INSERT ON admissions
FOR EACH ROW
BEGIN
    IF NEW.status = 'ADMITTED' THEN
        UPDATE wards SET occupied_beds = occupied_beds + 1 WHERE ward_id = NEW.ward_id;
    END IF;

    INSERT INTO admission_audit (admission_id, action_type, ward_id, patient_name)
    VALUES (NEW.admission_id, 'INSERT', NEW.ward_id, NEW.patient_name);
END //

CREATE TRIGGER trg_admissions_after_update
AFTER UPDATE ON admissions
FOR EACH ROW
BEGIN
    IF OLD.status = 'ADMITTED' AND NEW.status = 'DISCHARGED' THEN
        UPDATE wards SET occupied_beds = occupied_beds - 1 WHERE ward_id = NEW.ward_id;
    END IF;

    INSERT INTO admission_audit (admission_id, action_type, ward_id, patient_name)
    VALUES (NEW.admission_id, 'UPDATE', NEW.ward_id, NEW.patient_name);
END //

CREATE TRIGGER trg_admissions_after_delete
AFTER DELETE ON admissions
FOR EACH ROW
BEGIN
    IF OLD.status = 'ADMITTED' THEN
        UPDATE wards SET occupied_beds = occupied_beds - 1 WHERE ward_id = OLD.ward_id;
    END IF;

    INSERT INTO admission_audit (admission_id, action_type, ward_id, patient_name)
    VALUES (OLD.admission_id, 'DELETE', OLD.ward_id, OLD.patient_name);
END //

DELIMITER ;

SELECT TRIGGER_NAME, EVENT_MANIPULATION, EVENT_OBJECT_TABLE, ACTION_TIMING
FROM information_schema.TRIGGERS
WHERE TRIGGER_SCHEMA = 'bed_capacity_db'
ORDER BY TRIGGER_NAME;

/*
output
Triggers created: trg_admissions_before_insert, trg_admissions_after_insert, trg_admissions_after_update, trg_admissions_after_delete.

we created a before insert trigger that checks ward capacity and blocks over capacity admissions
we added after insert update and delete triggers to maintain occupied beds and log every admission change
using select for update in before insert prevents concurrent sessions from taking the last bed at once
*/
