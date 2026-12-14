USE hospital_management_db;

-- Keep invoice status synchronized after successful payments.
DROP TRIGGER IF EXISTS trg_payment_after_insert;
DELIMITER //
CREATE TRIGGER trg_payment_after_insert
AFTER INSERT ON Payment
FOR EACH ROW
BEGIN
    DECLARE v_paid DECIMAL(10,2);
    DECLARE v_net DECIMAL(10,2);

    IF NEW.Payment_Status = 'Successful' THEN
        SELECT COALESCE(SUM(Amount),0) INTO v_paid
        FROM Payment
        WHERE Invoice_ID = NEW.Invoice_ID AND Payment_Status = 'Successful';

        SELECT Net_Amount INTO v_net
        FROM Invoice
        WHERE Invoice_ID = NEW.Invoice_ID;

        UPDATE Invoice
        SET Invoice_Status = CASE
            WHEN v_paid >= v_net THEN 'Paid'
            WHEN v_paid > 0 THEN 'Partially Paid'
            ELSE 'Unpaid'
        END
        WHERE Invoice_ID = NEW.Invoice_ID;
    END IF;
END //
DELIMITER ;

-- Mark a room occupied when an active allocation is inserted.
DROP TRIGGER IF EXISTS trg_room_allocation_after_insert;
DELIMITER //
CREATE TRIGGER trg_room_allocation_after_insert
AFTER INSERT ON Room_Allocation
FOR EACH ROW
BEGIN
    IF NEW.Release_Date IS NULL THEN
        UPDATE Room SET Room_Status = 'Occupied' WHERE Room_ID = NEW.Room_ID;
    END IF;
END //
DELIMITER ;

-- Mark the room available when an allocation is released.
DROP TRIGGER IF EXISTS trg_room_allocation_after_update;
DELIMITER //
CREATE TRIGGER trg_room_allocation_after_update
AFTER UPDATE ON Room_Allocation
FOR EACH ROW
BEGIN
    IF OLD.Release_Date IS NULL AND NEW.Release_Date IS NOT NULL THEN
        UPDATE Room SET Room_Status = 'Available' WHERE Room_ID = NEW.Room_ID;
    END IF;
END //
DELIMITER ;
