USE hospital_management_db;

-- Cursor example: display invoice IDs and their outstanding balances.
DROP PROCEDURE IF EXISTS ShowOutstandingInvoices;
DELIMITER //
CREATE PROCEDURE ShowOutstandingInvoices()
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE v_invoice_id INT;
    DECLARE v_balance DECIMAL(10,2);

    DECLARE invoice_cursor CURSOR FOR
        SELECT Invoice_ID, Balance
        FROM vw_invoice_balance
        WHERE Balance > 0;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    DROP TEMPORARY TABLE IF EXISTS OutstandingInvoiceReport;
    CREATE TEMPORARY TABLE OutstandingInvoiceReport (
        Invoice_ID INT,
        Outstanding_Balance DECIMAL(10,2)
    );

    OPEN invoice_cursor;

    read_loop: LOOP
        FETCH invoice_cursor INTO v_invoice_id, v_balance;
        IF done = 1 THEN
            LEAVE read_loop;
        END IF;

        INSERT INTO OutstandingInvoiceReport
        VALUES (v_invoice_id, v_balance);
    END LOOP;

    CLOSE invoice_cursor;

    SELECT * FROM OutstandingInvoiceReport;
END //
DELIMITER ;

-- Run: CALL ShowOutstandingInvoices();
