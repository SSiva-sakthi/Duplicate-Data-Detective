USE duplicate_data_detective;

-- FINAL ISSUE REPORT

SELECT
    'Duplicate Email' AS issue_type,
    COALESCE((
        SELECT SUM(total)
        FROM (
            SELECT COUNT(*) AS total
            FROM customers
            WHERE email IS NOT NULL AND TRIM(email) <> ''
            GROUP BY email
            HAVING COUNT(*) > 1
        ) AS d
    ), 0) AS affected_records,
    'Email addresses appear more than once' AS description

UNION ALL

SELECT
    'Duplicate Phone',
    COALESCE((
        SELECT SUM(total)
        FROM (
            SELECT COUNT(*) AS total
            FROM customers
            WHERE phone IS NOT NULL AND TRIM(phone) <> ''
            GROUP BY phone
            HAVING COUNT(*) > 1
        ) AS p
    ), 0),
    'Phone numbers appear more than once'

UNION ALL

SELECT
    'Potential Duplicate Names',
    COALESCE((
        SELECT SUM(total)
        FROM (
            SELECT COUNT(*) AS total
            FROM customers
            WHERE first_name IS NOT NULL
              AND last_name IS NOT NULL
              AND TRIM(first_name) <> ''
              AND TRIM(last_name) <> ''
            GROUP BY LOWER(TRIM(first_name)), LOWER(TRIM(last_name))
            HAVING COUNT(*) > 1
        ) AS n
    ), 0),
    'Customer names match after normalization'

UNION ALL

SELECT
    'Missing Customer Information',
    (
        SELECT COUNT(*)
        FROM customers
        WHERE first_name IS NULL OR TRIM(first_name) = ''
           OR last_name IS NULL OR TRIM(last_name) = ''
           OR email IS NULL OR TRIM(email) = ''
           OR phone IS NULL OR TRIM(phone) = ''
           OR city IS NULL OR TRIM(city) = ''
    ),
    'One or more customer fields are NULL or empty'

UNION ALL

SELECT
    'Invalid Email',
    (
        SELECT COUNT(*)
        FROM customers
        WHERE email IS NOT NULL
          AND TRIM(email) <> ''
          AND TRIM(email) NOT REGEXP
          '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+[.][A-Za-z]{2,}$'
    ),
    'Email addresses do not match the basic format';