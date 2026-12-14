USE hospital_management_db;

-- TRANSACTION 1: valid payment, then COMMIT.
START TRANSACTION;
INSERT INTO Payment
(Payment_ID, Invoice_ID, Payment_Date, Amount, Payment_Method, Transaction_Reference, Payment_Status)
VALUES
(1291, 1101, CURRENT_DATE, 200.00, 'UPI', 'TXN-HMS-COMMIT-01', 'Successful');
COMMIT;

-- TRANSACTION 2: example of ROLLBACK.
-- This temporary change is undone by ROLLBACK.
START TRANSACTION;
UPDATE Medicine
SET Stock_Quantity = Stock_Quantity - 1
WHERE Medicine_ID = 801 AND Stock_Quantity > 0;
ROLLBACK;

-- Verify:
SELECT * FROM Payment WHERE Payment_ID = 1291;
SELECT Medicine_ID, Medicine_Name, Stock_Quantity FROM Medicine WHERE Medicine_ID = 801;
