USE hospital_management_db;

DROP PROCEDURE IF EXISTS GetPatientAppointments;
DELIMITER //
CREATE PROCEDURE GetPatientAppointments(IN p_patient_id INT)
BEGIN
    SELECT a.Appointment_ID, a.Appointment_Date, a.Appointment_Time,
           a.Appointment_Status, d.Doctor_Name, d.Specialization
    FROM Appointment a
    JOIN Doctor d ON a.Doctor_ID = d.Doctor_ID
    WHERE a.Patient_ID = p_patient_id
    ORDER BY a.Appointment_Date, a.Appointment_Time;
END //
DELIMITER ;

DROP FUNCTION IF EXISTS GetInvoiceBalance;
DELIMITER //
CREATE FUNCTION GetInvoiceBalance(p_invoice_id INT)
RETURNS DECIMAL(10,2)
READS SQL DATA
BEGIN
    DECLARE v_net DECIMAL(10,2) DEFAULT 0;
    DECLARE v_paid DECIMAL(10,2) DEFAULT 0;

    SELECT Net_Amount INTO v_net
    FROM Invoice
    WHERE Invoice_ID = p_invoice_id;

    SELECT COALESCE(SUM(Amount),0) INTO v_paid
    FROM Payment
    WHERE Invoice_ID = p_invoice_id AND Payment_Status = 'Successful';

    RETURN v_net - v_paid;
END //
DELIMITER ;

-- Examples:
-- CALL GetPatientAppointments(101);
-- SELECT GetInvoiceBalance(1101) AS Remaining_Balance;
