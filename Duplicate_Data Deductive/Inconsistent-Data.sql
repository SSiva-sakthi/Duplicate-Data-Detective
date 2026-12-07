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
SELECT
    customer_id,
    first_name,
    last_name,
    email
FROM customers
WHERE email IS NULL
   OR TRIM(email) = '';