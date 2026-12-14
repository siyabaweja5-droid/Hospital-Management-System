USE hospital_management_db;

CREATE OR REPLACE VIEW vw_patient_appointments AS
SELECT a.Appointment_ID, p.Patient_ID,
       CONCAT(p.First_Name,' ',p.Last_Name) AS Patient_Name,
       d.Doctor_Name, dep.Department_Name,
       a.Appointment_Date, a.Appointment_Time, a.Appointment_Status
FROM Appointment a
JOIN Patient p ON a.Patient_ID = p.Patient_ID
JOIN Doctor d ON a.Doctor_ID = d.Doctor_ID
JOIN Department dep ON d.Department_ID = dep.Department_ID;

CREATE OR REPLACE VIEW vw_invoice_balance AS
SELECT i.Invoice_ID, i.Patient_ID, i.Invoice_Date, i.Net_Amount,
       COALESCE(SUM(CASE WHEN p.Payment_Status='Successful' THEN p.Amount ELSE 0 END),0) AS Amount_Paid,
       i.Net_Amount - COALESCE(SUM(CASE WHEN p.Payment_Status='Successful' THEN p.Amount ELSE 0 END),0) AS Balance
FROM Invoice i
LEFT JOIN Payment p ON i.Invoice_ID = p.Invoice_ID
WHERE i.Invoice_Status <> 'Cancelled'
GROUP BY i.Invoice_ID, i.Patient_ID, i.Invoice_Date, i.Net_Amount;

-- Test the views:
SELECT * FROM vw_patient_appointments;
SELECT * FROM vw_invoice_balance;
