-- Duplicate Detection query
USE duplicate_data_detective;                                                         

SELECT email FROM customers GROUP BY email;

SELECT email, COUNT(*) AS total_records FROM customers GROUP BY email;
-- Duplicate Emails 
SELECT email, COUNT(*) AS total_records FROM customers WHERE email IS NOT NULL AND TRIM(email) <> '' GROUP BY email HAVING COUNT(*) > 1;
-- Duplicate phone numbers
SELECT phone, COUNT(*) AS total_records FROM customers WHERE phone IS NOT NULL AND TRIM(phone) <> '' GROUP BY phone HAVING COUNT(*) > 1;
