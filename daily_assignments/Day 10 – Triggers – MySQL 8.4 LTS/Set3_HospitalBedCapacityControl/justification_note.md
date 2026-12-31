# Set 3 – Hospital Bed Capacity Control: Justification & JDBC Testing Note

## 1. Multi-Row Insert Behaviour on InnoDB
ICU-East has `total_beds = 3` and `occupied_beds = 2` (`1` bed free). In the 2-row `INSERT` (`Rohan`, `Meera`), `Rohan` succeeds and increments `occupied_beds` to `3`, causing `Meera` to fail `BEFORE INSERT` with `SQLSTATE '45000'`. Because InnoDB executes every DML statement atomically, the **entire statement rolls back**—neither patient is admitted and `occupied_beds` stays `2`.

## 2. When `CHECK` Constraint or Stored Procedure Is Better Than a Trigger
- **`CHECK` Constraint Is Better** for single-row column rules directly on one table (e.g., `CHECK (occupied_beds <= total_beds)` and `CHECK (occupied_beds >= 0)` on `wards`)—faster, declarative, and visible in `SHOW CREATE TABLE`.
- **Stored Procedure (`sp_admit_patient`) Is Better** when admission spans multiple workflows (locking the ward, allocating a specific bed ID, creating an initial billing record, and handling `ROLLBACK` explicitly) because procedures keep business logic explicit and easier to debug than hidden triggers.

## 3. Testing the Trigger from Java Using JDBC
```java
String sql = "INSERT INTO admissions (ward_id, patient_name, admit_date, status) VALUES (?, ?, CURDATE(), 'ADMITTED')";
try (PreparedStatement ps = conn.prepareStatement(sql)) {
    ps.setInt(1, 1);
    ps.setString(2, "Meera");
    ps.executeUpdate();
} catch (SQLException ex) {
    if ("45000".equals(ex.getSQLState())) {
        System.out.println("Blocked as expected: " + ex.getMessage());
    } else {
        throw ex;
    }
}
```
In JUnit, insert into a full ward (`occupied_beds == total_beds`), assert `SQLException` is thrown with `ex.getSQLState().equals("45000")` and `ex.getErrorCode() == 1644`, and verify the `admissions` row count did not change.

```text
we explained how innodb rolls back an entire multi row insert atomically when one row exceeds ward capacity
we compared triggers against check constraints for single table rules and stored procedures for multi step workflows
we also showed how a java jdbc test catches sqlstate 45000 to verify the trigger blocks full ward admissions
```
