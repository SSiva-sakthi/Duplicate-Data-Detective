-- Data Cleanup
USE duplicate_data_detective;

-- Create a backup before making changes
CREATE TABLE customers_backup AS
SELECT * FROM customers;
show tables;

-- Remove leading and trailing spaces
UPDATE customers
SET
    first_name = TRIM(first_name),
    last_name = TRIM(last_name)
WHERE customer_id > 0
  AND (
      first_name <> TRIM(first_name)
      OR last_name <> TRIM(last_name)
  );
  SELECT * FROM customers;
  