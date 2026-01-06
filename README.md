# Hospital-Management-System-SQL

The Hospital Management System is a SQL-based project developed using MySQL Workbench to demonstrate how relational databases are designed, populated, and analyzed for real-world hospital operations.
This project models key hospital entities such as departments, doctors, patients, appointments, treatments, and billing, and uses SQL queries to extract meaningful insights from the data.
The project focuses on database design, relationships, and analytical querying, making it suitable for academic submission as well as a portfolio project for Data Analyst / SQL roles.

**Objectives**
-Design a normalized relational database for hospital management
-Establish relationships using primary and foreign keys
-Insert realistic sample data using DML operations
-Perform data analysis using SQL queries
-Implement Views, CASE statements, and Subqueries
-Generate insights related to appointments, treatments, and billing

**Database Schema**
-The database hospital_management_system consists of the following tables:
-Departments – Stores hospital department details
-Doctors – Stores doctor information and department mapping
-Patients – Stores patient demographic details
-Appointments – Tracks doctor–patient appointments
-Treatments – Records treatments and their costs
-Billing – Manages billing amounts and payment status
Relationships are maintained using foreign key constraints to ensure data integrity.

**Key SQL Concepts Implemented**
-CREATE DATABASE, CREATE TABLE
-Primary Keys & Foreign Keys
-INSERT, SELECT
-INNER JOIN, LEFT JOIN
-GROUP BY, ORDER BY, Aggregate Functions
-Views
-CASE statements
-Subqueries

**Sample Analysis Performed**
-Appointments with patient and doctor details
-Doctor-wise appointment count
-Treatments assigned to patients by doctors
-Total billing amount per patient
-Patient billing category (High / Medium / Low)
-Identification of repeat patients using subqueries

**Advanced SQL Features**
1) Views
-Simplified complex joins using reusable views such as:
-appointment_details
-patient_billing
2) CASE Statements
-Categorized patients based on billing amount
-Converted appointment status into meaningful remarks
3) Subqueries
-Identified patients with more than one appointment along with appointment count
