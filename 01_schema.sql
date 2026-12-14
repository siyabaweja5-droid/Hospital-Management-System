-- Hospital Management System
-- Schema based on the supplied DBMS case study PDF.
CREATE DATABASE IF NOT EXISTS hospital_management_db;
USE hospital_management_db;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS Payment;
DROP TABLE IF EXISTS Invoice;
DROP TABLE IF EXISTS Test_Record;
DROP TABLE IF EXISTS Laboratory_Test;
DROP TABLE IF EXISTS Prescription_Medicine;
DROP TABLE IF EXISTS Medicine;
DROP TABLE IF EXISTS Prescription;
DROP TABLE IF EXISTS Room_Allocation;
DROP TABLE IF EXISTS Room;
DROP TABLE IF EXISTS Admission;
DROP TABLE IF EXISTS Appointment;
DROP TABLE IF EXISTS Doctor;
DROP TABLE IF EXISTS Patient;
DROP TABLE IF EXISTS Department;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE Department (
    Department_ID INT PRIMARY KEY,
    Department_Name VARCHAR(100) NOT NULL UNIQUE,
    Location VARCHAR(100),
    Contact_Number VARCHAR(20),
    Description VARCHAR(500)
) ENGINE=InnoDB;

CREATE TABLE Patient (
    Patient_ID INT PRIMARY KEY,
    First_Name VARCHAR(60) NOT NULL,
    Last_Name VARCHAR(60) NOT NULL,
    Date_of_Birth DATE NOT NULL,
    Gender VARCHAR(20),
    Blood_Group VARCHAR(5),
    Phone VARCHAR(20) NOT NULL,
    Email VARCHAR(254) UNIQUE,
    House_No VARCHAR(30),
    Street VARCHAR(120),
    City VARCHAR(80),
    State VARCHAR(80),
    Postal_Code VARCHAR(15),
    CONSTRAINT chk_patient_dob CHECK (Date_of_Birth <= CURRENT_DATE)
) ENGINE=InnoDB;

CREATE TABLE Doctor (
    Doctor_ID INT PRIMARY KEY,
    Department_ID INT NOT NULL,
    Doctor_Name VARCHAR(120) NOT NULL,
    Qualification VARCHAR(150),
    Specialization VARCHAR(100),
    Phone VARCHAR(20),
    Email VARCHAR(254) UNIQUE,
    Experience_Years SMALLINT,
    Consultation_Fee DECIMAL(10,2) NOT NULL,
    CONSTRAINT chk_doctor_experience CHECK (Experience_Years IS NULL OR Experience_Years >= 0),
    CONSTRAINT chk_doctor_fee CHECK (Consultation_Fee >= 0),
    CONSTRAINT fk_doctor_department FOREIGN KEY (Department_ID) REFERENCES Department(Department_ID)
) ENGINE=InnoDB;

CREATE TABLE Appointment (
    Appointment_ID INT PRIMARY KEY,
    Patient_ID INT NOT NULL,
    Doctor_ID INT NOT NULL,
    Appointment_Date DATE NOT NULL,
    Appointment_Time TIME NOT NULL,
    Appointment_Status VARCHAR(20) NOT NULL DEFAULT 'Scheduled',
    Reason VARCHAR(500),
    Booking_Date DATE NOT NULL,
    CONSTRAINT chk_appointment_status CHECK (Appointment_Status IN ('Scheduled','Completed','Cancelled','No-Show')),
    CONSTRAINT fk_appointment_patient FOREIGN KEY (Patient_ID) REFERENCES Patient(Patient_ID),
    CONSTRAINT fk_appointment_doctor FOREIGN KEY (Doctor_ID) REFERENCES Doctor(Doctor_ID)
) ENGINE=InnoDB;

CREATE TABLE Admission (
    Admission_ID INT PRIMARY KEY,
    Patient_ID INT NOT NULL,
    Admission_Date DATE NOT NULL,
    Discharge_Date DATE,
    Admission_Type VARCHAR(40),
    Diagnosis VARCHAR(500),
    Admission_Status VARCHAR(20) NOT NULL DEFAULT 'Active',
    CONSTRAINT chk_admission_status CHECK (Admission_Status IN ('Active','Discharged','Cancelled')),
    CONSTRAINT chk_discharge_date CHECK (Discharge_Date IS NULL OR Discharge_Date >= Admission_Date),
    CONSTRAINT chk_discharged_date CHECK (Admission_Status <> 'Discharged' OR Discharge_Date IS NOT NULL),
    CONSTRAINT fk_admission_patient FOREIGN KEY (Patient_ID) REFERENCES Patient(Patient_ID)
) ENGINE=InnoDB;

CREATE TABLE Room (
    Room_ID INT PRIMARY KEY,
    Room_Number VARCHAR(20) NOT NULL UNIQUE,
    Room_Type VARCHAR(40),
    Floor SMALLINT,
    Daily_Charge DECIMAL(10,2) NOT NULL,
    Room_Status VARCHAR(20) NOT NULL DEFAULT 'Available',
    CONSTRAINT chk_room_charge CHECK (Daily_Charge >= 0),
    CONSTRAINT chk_room_status CHECK (Room_Status IN ('Available','Occupied','Maintenance','Reserved'))
) ENGINE=InnoDB;

CREATE TABLE Room_Allocation (
    Allocation_ID INT PRIMARY KEY,
    Admission_ID INT NOT NULL,
    Room_ID INT NOT NULL,
    Allocation_Date DATE NOT NULL,
    Release_Date DATE,
    CONSTRAINT chk_allocation_dates CHECK (Release_Date IS NULL OR Release_Date >= Allocation_Date),
    CONSTRAINT fk_allocation_admission FOREIGN KEY (Admission_ID) REFERENCES Admission(Admission_ID),
    CONSTRAINT fk_allocation_room FOREIGN KEY (Room_ID) REFERENCES Room(Room_ID)
) ENGINE=InnoDB;

CREATE TABLE Prescription (
    Prescription_ID INT PRIMARY KEY,
    Doctor_ID INT NOT NULL,
    Patient_ID INT NOT NULL,
    Prescription_Date DATE NOT NULL,
    Instructions VARCHAR(500),
    Duration VARCHAR(100),
    Diagnosis_Note VARCHAR(500),
    CONSTRAINT chk_prescription_date CHECK (Prescription_Date <= CURRENT_DATE),
    CONSTRAINT fk_prescription_doctor FOREIGN KEY (Doctor_ID) REFERENCES Doctor(Doctor_ID),
    CONSTRAINT fk_prescription_patient FOREIGN KEY (Patient_ID) REFERENCES Patient(Patient_ID)
) ENGINE=InnoDB;

CREATE TABLE Medicine (
    Medicine_ID INT PRIMARY KEY,
    Medicine_Name VARCHAR(120) NOT NULL,
    Manufacturer VARCHAR(120),
    Medicine_Type VARCHAR(60),
    Unit_Price DECIMAL(10,2) NOT NULL,
    Stock_Quantity INT NOT NULL DEFAULT 0,
    Expiry_Date DATE,
    CONSTRAINT chk_medicine_price CHECK (Unit_Price >= 0),
    CONSTRAINT chk_medicine_stock CHECK (Stock_Quantity >= 0)
) ENGINE=InnoDB;

CREATE TABLE Prescription_Medicine (
    Prescription_ID INT NOT NULL,
    Medicine_ID INT NOT NULL,
    Dosage VARCHAR(100),
    Frequency VARCHAR(100),
    Duration VARCHAR(100),
    Quantity INT NOT NULL,
    Instructions VARCHAR(300),
    PRIMARY KEY (Prescription_ID, Medicine_ID),
    CONSTRAINT chk_prescribed_quantity CHECK (Quantity > 0),
    CONSTRAINT fk_pm_prescription FOREIGN KEY (Prescription_ID) REFERENCES Prescription(Prescription_ID),
    CONSTRAINT fk_pm_medicine FOREIGN KEY (Medicine_ID) REFERENCES Medicine(Medicine_ID)
) ENGINE=InnoDB;

CREATE TABLE Laboratory_Test (
    Test_ID INT PRIMARY KEY,
    Test_Name VARCHAR(120) NOT NULL,
    Test_Category VARCHAR(100),
    Test_Cost DECIMAL(10,2) NOT NULL,
    Normal_Range VARCHAR(120),
    Test_Description VARCHAR(500),
    CONSTRAINT chk_test_cost CHECK (Test_Cost >= 0)
) ENGINE=InnoDB;

CREATE TABLE Test_Record (
    Test_Record_ID INT PRIMARY KEY,
    Patient_ID INT NOT NULL,
    Test_ID INT NOT NULL,
    Test_Date DATE NOT NULL,
    Result VARCHAR(500),
    Result_Status VARCHAR(20) NOT NULL DEFAULT 'Pending',
    Remarks VARCHAR(500),
    CONSTRAINT chk_test_result_status CHECK (Result_Status IN ('Pending','Completed','Cancelled')),
    CONSTRAINT fk_testrecord_patient FOREIGN KEY (Patient_ID) REFERENCES Patient(Patient_ID),
    CONSTRAINT fk_testrecord_test FOREIGN KEY (Test_ID) REFERENCES Laboratory_Test(Test_ID)
) ENGINE=InnoDB;

CREATE TABLE Invoice (
    Invoice_ID INT PRIMARY KEY,
    Patient_ID INT NOT NULL,
    Invoice_Date DATE NOT NULL,
    Total_Amount DECIMAL(10,2) NOT NULL,
    Discount DECIMAL(10,2) NOT NULL DEFAULT 0,
    Tax DECIMAL(10,2) NOT NULL DEFAULT 0,
    Net_Amount DECIMAL(10,2) NOT NULL,
    Invoice_Status VARCHAR(20) NOT NULL DEFAULT 'Unpaid',
    CONSTRAINT chk_invoice_amounts CHECK (Total_Amount >= 0 AND Discount >= 0 AND Tax >= 0 AND Net_Amount >= 0),
    CONSTRAINT chk_invoice_status CHECK (Invoice_Status IN ('Unpaid','Partially Paid','Paid','Cancelled')),
    CONSTRAINT fk_invoice_patient FOREIGN KEY (Patient_ID) REFERENCES Patient(Patient_ID)
) ENGINE=InnoDB;

CREATE TABLE Payment (
    Payment_ID INT PRIMARY KEY,
    Invoice_ID INT NOT NULL,
    Payment_Date DATE NOT NULL,
    Amount DECIMAL(10,2) NOT NULL,
    Payment_Method VARCHAR(30) NOT NULL,
    Transaction_Reference VARCHAR(100) UNIQUE,
    Payment_Status VARCHAR(20) NOT NULL DEFAULT 'Successful',
    CONSTRAINT chk_payment_amount CHECK (Amount > 0),
    CONSTRAINT chk_payment_method CHECK (Payment_Method IN ('Cash','Card','UPI','Bank Transfer')),
    CONSTRAINT chk_payment_status CHECK (Payment_Status IN ('Successful','Pending','Failed','Refunded')),
    CONSTRAINT fk_payment_invoice FOREIGN KEY (Invoice_ID) REFERENCES Invoice(Invoice_ID)
) ENGINE=InnoDB;
