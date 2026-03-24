USE sakila;

-- 1
SELECT DISTINCT
    district
FROM
    address
WHERE
    POSITION('K' IN district) = 1
    AND district NOT LIKE '% %'
    AND district LIKE '%a';

-- 2
SELECT
    *
FROM
    payment
WHERE
    payment_date BETWEEN '2005-06-15' AND '2005-06-19'
    AND amount > 10;

-- 3
SELECT
    *
FROM
    rental
ORDER BY
    rental_date DESC
LIMIT
    5;

-- 4
SELECT
    REPLACE(LOWER(first_name), 'll', 'pp') AS FIRST_NAME,
    LOWER(last_name) AS LAST_NAME
FROM
    customer
WHERE
    first_name = 'Kelly'
    OR first_name = 'Willie'
    AND active = 1;

-- 5
SELECT
    LEFT(email, POSITION('@' IN email) - 1) AS email_name,
    RIGHT(email, LENGTH(email) - POSITION('@' IN email)) AS email_service
FROM
    customer;

-- 6
SELECT
    CONCAT(
        UPPER(LEFT(SUBSTRING_INDEX (email, '@', 1), 1)),
        LOWER(SUBSTR(SUBSTRING_INDEX (email, '@', 1), 2))
    ) AS email_name,
    CONCAT(
        UPPER(LEFT(SUBSTRING_INDEX (email, '@', -1), 1)),
        LOWER(SUBSTR(SUBSTRING_INDEX (email, '@', -1), 2))
    ) AS email_service
FROM
    customer;