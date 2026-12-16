-- Unity Care Clinic: 20 query exercises.
-- Run after ddl.sql and dml.sql. Note: ex1, ex17 and ex18 change data
-- (insert / delete / update), so run dml.sql again to restore the seed.

USE UCC;

-- ex1 CRUD Operations
-- INSERT IGNORE keeps the exercise re-runnable (phone_number is unique)
INSERT IGNORE INTO patients (first_name, last_name, date_of_birth, gender, phone_number, email, address)
VALUES ('Alex', 'Johnson', '1990-07-15', 'Male', '1234567890', NULL, NULL);

-- ex2 SELECT Statement
SELECT *
FROM departments;

-- ex3 ORDER BY Clause
SELECT *
FROM patients
ORDER BY date_of_birth;

-- ex4 Compter les patients par sexe (GROUP BY)
SELECT gender, COUNT(*) AS "patients number"
FROM patients
GROUP BY gender;

-- ex5 LIMIT Clause
SELECT *
FROM doctors
LIMIT 3;

-- ex6 WHERE Clause
SELECT *
FROM patients
WHERE date_of_birth >= '2000-01-01';

-- ex7 Logical Operators
-- the parentheses matter: without them AND binds tighter than OR and
-- every Neurology row would match regardless of the join condition
SELECT doc.*
FROM doctors AS doc
JOIN departments AS dep
    ON doc.department_id = dep.department_id
WHERE dep.department_name = 'Cardiology'
   OR dep.department_name = 'Neurology';

-- ex8 Special Operators
SELECT *
FROM admissions
WHERE admission_date BETWEEN '2024-12-01' AND '2024-12-07';

-- ex9 Conditional Expressions
SELECT first_name, last_name, date_of_birth,
CASE
    WHEN date_of_birth IS NULL THEN 'Unknown'
    WHEN TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) < 18 THEN 'Minor'
    WHEN TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) < 60 THEN 'Adult'
    ELSE 'Senior'
END AS 'Category'
FROM patients;

-- ex10 AGGREGATE Functions
SELECT COUNT(*) AS "appointments number"
FROM appointments;

-- ex11 COUNT avec GROUP BY
-- LEFT JOIN so departments without doctors are listed too (count 0)
SELECT dep.department_name, COUNT(doc.doctor_id) AS "doctors number in department"
FROM departments AS dep
LEFT JOIN doctors AS doc
    ON doc.department_id = dep.department_id
GROUP BY dep.department_name;

-- ex12 AVG
SELECT AVG(TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE())) AS "Average age"
FROM patients;

-- ex13 MAX
SELECT MAX(TIMESTAMP(appointment_date, appointment_time)) AS "Latest appointment"
FROM appointments;

-- ex14 COUNT (instead of SUM)
-- LEFT JOIN so rooms that never had an admission are listed too (count 0)
SELECT r.room_number, COUNT(a.admission_id) AS "admission number per room"
FROM rooms AS r
LEFT JOIN admissions AS a
    ON a.room_id = r.room_id
GROUP BY r.room_number;

-- ex15 Constraints
SELECT *
FROM patients
WHERE email IS NULL;

-- ex16 Jointure
SELECT d.first_name AS "Doctor's name", p.first_name AS "Patient's name"
FROM doctors AS d
JOIN appointments AS a
    ON d.doctor_id = a.doctor_id
JOIN patients AS p
    ON a.patient_id = p.patient_id;

-- ex17 DELETE
DELETE FROM appointments
WHERE appointment_date <= '2024-01-01';

-- ex18 UPDATE
UPDATE departments
SET department_name = 'Cancer Treatment'
WHERE department_name = 'Oncology';

-- ex19 HAVING Clause
SELECT COUNT(*) AS `How many are`, gender
FROM patients
GROUP BY gender
HAVING `How many are` >= 2;

    -- comparison
SELECT COUNT(*) AS `How many are`, gender
FROM patients
GROUP BY gender;

-- ex20 Créer une vue
-- an admission is active until its discharge date; a NULL discharge
-- date means the patient is still admitted
CREATE OR REPLACE VIEW `Active admissions` AS
SELECT *
FROM admissions
WHERE admission_date <= CURDATE()
  AND (discharge_date IS NULL OR discharge_date >= CURDATE());

SELECT *
FROM `Active admissions`;
