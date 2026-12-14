USE hospital_management_db;

-- 1. Display all registered patients.
SELECT * FROM Patient;

-- 2. Patient and their appointments with doctor details (JOIN).
SELECT a.Appointment_ID, CONCAT(p.First_Name,' ',p.Last_Name) AS Patient_Name,
       d.Doctor_Name, d.Specialization, a.Appointment_Date, a.Appointment_Time,
       a.Appointment_Status
FROM Appointment a
JOIN Patient p ON a.Patient_ID = p.Patient_ID
JOIN Doctor d ON a.Doctor_ID = d.Doctor_ID
ORDER BY a.Appointment_Date, a.Appointment_Time;

-- 3. Doctors with their department names (JOIN).
SELECT d.Doctor_Name, d.Specialization, dep.Department_Name
FROM Doctor d
JOIN Department dep ON d.Department_ID = dep.Department_ID;

-- 4. Patients who have at least one appointment (subquery with EXISTS).
SELECT p.Patient_ID, p.First_Name, p.Last_Name
FROM Patient p
WHERE EXISTS (SELECT 1 FROM Appointment a WHERE a.Patient_ID = p.Patient_ID);

-- 5. Doctors whose consultation fee is above the average fee (subquery).
SELECT Doctor_Name, Consultation_Fee
FROM Doctor
WHERE Consultation_Fee > (SELECT AVG(Consultation_Fee) FROM Doctor);

-- 6. Count appointments by status.
SELECT Appointment_Status, COUNT(*) AS Total_Appointments
FROM Appointment
GROUP BY Appointment_Status;

-- 7. Total successful payments for each invoice.
SELECT i.Invoice_ID, i.Net_Amount,
       COALESCE(SUM(CASE WHEN p.Payment_Status='Successful' THEN p.Amount ELSE 0 END),0) AS Amount_Paid
FROM Invoice i
LEFT JOIN Payment p ON i.Invoice_ID = p.Invoice_ID
GROUP BY i.Invoice_ID, i.Net_Amount;

-- 8. Patients with their admission and current room (JOIN).
SELECT p.Patient_ID, CONCAT(p.First_Name,' ',p.Last_Name) AS Patient_Name,
       ad.Admission_ID, r.Room_Number, ad.Admission_Status
FROM Patient p
JOIN Admission ad ON p.Patient_ID = ad.Patient_ID
LEFT JOIN Room_Allocation ra ON ad.Admission_ID = ra.Admission_ID AND ra.Release_Date IS NULL
LEFT JOIN Room r ON ra.Room_ID = r.Room_ID;

-- 9. Laboratory tests and patient results.
SELECT p.Patient_ID, CONCAT(p.First_Name,' ',p.Last_Name) AS Patient_Name,
       lt.Test_Name, tr.Test_Date, tr.Result, tr.Result_Status
FROM Test_Record tr
JOIN Patient p ON tr.Patient_ID = p.Patient_ID
JOIN Laboratory_Test lt ON tr.Test_ID = lt.Test_ID;

-- 10. Medicines that are not expired and have stock available.
SELECT Medicine_ID, Medicine_Name, Stock_Quantity, Expiry_Date
FROM Medicine
WHERE Stock_Quantity > 0 AND (Expiry_Date IS NULL OR Expiry_Date >= CURRENT_DATE);

-- 11. Patients whose invoice balance is greater than zero.
SELECT i.Invoice_ID, CONCAT(p.First_Name,' ',p.Last_Name) AS Patient_Name,
       i.Net_Amount - COALESCE(SUM(CASE WHEN pay.Payment_Status='Successful' THEN pay.Amount ELSE 0 END),0) AS Balance
FROM Invoice i
JOIN Patient p ON i.Patient_ID = p.Patient_ID
LEFT JOIN Payment pay ON i.Invoice_ID = pay.Invoice_ID
WHERE i.Invoice_Status <> 'Cancelled'
GROUP BY i.Invoice_ID, p.First_Name, p.Last_Name, i.Net_Amount
HAVING Balance > 0;

-- 12. Department-wise doctor count.
SELECT dep.Department_Name, COUNT(d.Doctor_ID) AS Doctor_Count
FROM Department dep
LEFT JOIN Doctor d ON dep.Department_ID = d.Department_ID
GROUP BY dep.Department_ID, dep.Department_Name;
