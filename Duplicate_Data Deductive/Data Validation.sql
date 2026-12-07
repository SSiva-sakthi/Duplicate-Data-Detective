-- Detect inconsistent customer names
USE duplicate_data_detective;

SELECT customer_id, first_name, TRIM(first_name) AS cleaned_name FROM customers;
SELECT
    LOWER(TRIM(first_name)) AS normalized_first_name,
    LOWER(TRIM(last_name)) AS normalized_last_name,
    COUNT(*) AS total_records
FROM customers
WHERE first_name IS NOT NULL
  AND last_name IS NOT NULL
  AND TRIM(first_name) <> ''
  AND TRIM(last_name) <> ''
GROUP BY
    LOWER(TRIM(first_name)),
    LOWER(TRIM(last_name))
HAVING COUNT(*) > 1;


-- Detect missing customer information

-- Find all missing or blank email addresses
SELECT * FROM customers
WHERE first_name IS NULL OR TRIM(first_name) = ''
   OR last_name IS NULL OR TRIM(last_name) = ''
   OR email IS NULL OR TRIM(email) = ''
   OR phone IS NULL OR TRIM(phone) = ''
   OR city IS NULL OR TRIM(city) = '';
   
-- Email validation
SELECT
    customer_id,
    email
FROM customers
WHERE email IS NOT NULL
  AND TRIM(email) <> ''
  AND TRIM(email) NOT REGEXP
  '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+[.][A-Za-z]{2,}$';
  