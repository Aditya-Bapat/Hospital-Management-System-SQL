create database hospital_management_system;
use hospital_management_system;

-- Creating Required Tables
-- Department Table
CREATE TABLE departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL
);

-- Doctor Table
CREATE TABLE doctors (
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    doctor_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100),
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

-- Patient Table
CREATE TABLE patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_name VARCHAR(100) NOT NULL,
    age INT,
    gender VARCHAR(10),
    phone VARCHAR(15)
);

-- Appointment Table
CREATE TABLE appointments (
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);

-- Treatment Table
CREATE TABLE treatments (
    treatment_id INT PRIMARY KEY AUTO_INCREMENT,
    appointment_id INT,
    treatment_description VARCHAR(200),
    treatment_cost DECIMAL(10,2),
    FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);

-- Billing Table
CREATE TABLE billing (
    bill_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    total_amount DECIMAL(10,2),
    payment_status VARCHAR(20),
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id)
);
 
-- Inserting Value in the Tables

INSERT INTO departments (department_name)VALUES ('Cardiology'), ('Neurology'), ('Orthopedics');

INSERT INTO doctors (doctor_name, specialization, department_id)
VALUES 
('Dr. Sharma', 'Heart Specialist', 1),
('Dr. Mehta', 'Brain Specialist', 2),
('Dr. Rao', 'Bone Specialist', 3);

INSERT INTO patients (patient_name, age, gender, phone)
VALUES 
('Rahul Verma', 32, 'Male', '9876543210'),
('Anita Singh', 45, 'Female', '9123456789');

INSERT INTO appointments (patient_id, doctor_id, appointment_date, status)
VALUES
(1, 1, '2026-01-02', 'Completed'),
(2, 2, '2026-01-03', 'Scheduled'),
(1, 2, '2026-01-04', 'Cancelled');
 
INSERT INTO treatments (appointment_id, treatment_description, treatment_cost)
VALUES
(1, 'ECG Test', 1500.00),
(1, 'Blood Test', 800.00),
(2, 'MRI Scan', 5000.00);
 
 INSERT INTO billing (patient_id, total_amount, payment_status)
VALUES
(1, 2300.00, 'Paid'),
(2, 5000.00, 'Pending');

select*from appointments;
select*from billing;
select*from departments;
select*from doctors;
select*from patients;
select*from treatments;

-- Appointments with patient & doctor name 
SELECT
p.patient_name,
d.doctor_name,
a.appointment_date,
a.status
FROM appointments a
JOIN patients p ON a.patient_id = p.patient_id
JOIN doctors d ON a.doctor_id = d.doctor_id;

-- Treatments with appointment info
SELECT
a.appointment_id,
t.treatment_description,
t.treatment_cost
FROM treatments t
JOIN appointments a
ON t.appointment_id = a.appointment_id;

-- Billing summary
SELECT
p.patient_name,
b.total_amount,
b.payment_status
FROM billing b
JOIN patients p
ON b.patient_id = p.patient_id;

-- List doctors with their departments 
SELECT d.doctor_name, d.specialization, dept.department_name
FROM doctors d
JOIN departments dept
ON d.department_id = dept.department_id;

-- Show appointments with patient & doctor name
SELECT a.appointment_date, a.status, p.patient_name, d.doctor_name
FROM appointments a
INNER JOIN patients p ON p.patient_id = a.patient_id
INNER JOIN doctors d ON d.doctor_id = a.doctor_id;

-- Count total appointments per doctor
 SELECT d.doctor_name, COUNT(a.appointment_id) AS Total_Appointment
 FROM doctors d
 LEFT JOIN appointments a 
 ON d.doctor_id = a.doctor_id
 GROUP BY d.doctor_name;
 
 -- Treatments assigned to Patients with the Doctor
 SELECT t.treatment_description, p.patient_name, d.doctor_name
 FROM treatments t
 INNER JOIN appointments a ON t.appointment_id = a.appointment_id
 INNER JOIN patients p ON a.patient_id = p.patient_id
 INNER JOIN doctors d ON a.doctor_id = d.doctor_id;
 
 -- Total billing amount per patient
 SELECT p.patient_name, SUM(total_amount) as Total_Billing_Amount
 FROM patients p
 INNER JOIN billing b ON p.patient_id = b.patient_id
 GROUP BY p.patient_name;
 
 -- A view that shows appointment details with patient name and doctor name. 
 CREATE VIEW appointment_details AS 
 SELECT
 a.appointment_id,
 p.patient_name,
 d.doctor_name,
 a.appointment_date,
 a.status
 FROM appointments a
 INNER JOIN patients p ON a.patient_id = p.patient_id
 INNER JOIN doctors d ON a.doctor_id = d.doctor_id;
 select * from appointment_details;
 
 -- A view that shows total billing amount and payment status per patient.
CREATE VIEW patient_billing AS
SELECT
    p.patient_id,
    p.patient_name,
    b.total_amount,
    b.payment_status
FROM patients p
JOIN billing b ON p.patient_id = b.patient_id;
SELECT * FROM patient_billing;

-- Show patients with a billing category based on total amount
SELECT p.patient_name, b.total_amount,
CASE WHEN b.total_amount >= 5000 THEN 'High'
	 WHEN b.total_amount BETWEEN 2000 AND 4999 THEN 'Medium'
     ELSE 'LOW'
END AS billing_category
FROM billing b
INNER JOIN patients p
ON b.patient_id = p.patient_id;

-- Display appointment status meaning
SELECT p.patient_name,a.appointment_id, a.appointment_date,
CASE WHEN status = 'Completed' THEN 'Done'
	 WHEN status = 'Scheduled' THEN 'Pending'
     WHEN status = 'Cancelled' THEN 'Cancelled'
     ELSE 'Unknown'
END AS appointment_remark
FROM appointments a
INNER JOIN patients p
ON a.patient_id=p.patient_id;

-- Show patients who have more than one appointment, along with the number of appointments they have.
SELECT p.patient_name,a.appointment_count
FROM patients p 
JOIN(
 SELECT patient_id, COUNT(appointment_id) AS appointment_count
  FROM appointments
  GROUP BY patient_id
  HAVING COUNT(appointment_id)>1
) a
ON p.patient_id = a.patient_id; 