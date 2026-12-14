USE hospital_management_db;

-- Indexes to speed up common patient, doctor and date-based searches.
CREATE INDEX idx_patient_name ON Patient(Last_Name, First_Name);
CREATE INDEX idx_appointment_date_status ON Appointment(Appointment_Date, Appointment_Status);
CREATE INDEX idx_appointment_doctor_date ON Appointment(Doctor_ID, Appointment_Date);
CREATE INDEX idx_admission_patient_status ON Admission(Patient_ID, Admission_Status);
CREATE INDEX idx_testrecord_patient_date ON Test_Record(Patient_ID, Test_Date);
CREATE INDEX idx_payment_invoice_status ON Payment(Invoice_ID, Payment_Status);

-- Check index usage (review the execution plan).
EXPLAIN SELECT * FROM Appointment
WHERE Doctor_ID = 201 AND Appointment_Date = '2026-12-18';
