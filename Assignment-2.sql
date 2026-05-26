#1. Identify Duplicates in Customer Table

INSERT INTO customer (
    store_id,
    first_name,
    last_name,
    email,
    address_id,
    active,
    create_date
)
VALUES
(1, 'JOHN', 'SMITH', 'john@gmail.com', 1, 1, CURDATE());

INSERT INTO customer (
    store_id,
    first_name,
    last_name,
    email,
    address_id,
    active,
    create_date
)
VALUES
(1, 'JOHN', 'SMITH', 'john@gmail.com', 1, 1, CURDATE());

SELECT 
    first_name,
    last_name,
    email,
    COUNT(*) AS duplicate_count
FROM customer
GROUP BY first_name, last_name, email
HAVING COUNT(*) > 1;

#This query identifies duplicate customer records in the customer table without 
#using customer_id.
 #It groups customers based on first_name, last_name, and email, then counts how many times the same details are repeated.

#GROUP BY combines rows having same customer details together.
#COUNT(*) counts repeated records
#HAVING COUNT(*) > 1 displays only duplicate entries.

#2. Number of Times Letter a Repeated in Film Descriptions

#This query counts how many times the letter a appears in each film description.
SELECT 
    film_id,
    title,
    LENGTH(LOWER(description)) 
    - LENGTH(REPLACE(LOWER(description), 'a', '')) AS a_count
FROM film;

#LOWER(description) converts text to lowercase.
#REPLACE() removes letter a; the difference between original length
# and new length gives the count

#3. Number of Times Each Vowel Repeated in Film Descriptions

##This query counts each vowel a, e, i, o, u in every film description.
SELECT 
    film_id,
    title,

    LENGTH(LOWER(description)) - LENGTH(REPLACE(LOWER(description), 'a', '')) AS a_count,
    LENGTH(LOWER(description)) - LENGTH(REPLACE(LOWER(description), 'e', '')) AS e_count,
    LENGTH(LOWER(description)) - LENGTH(REPLACE(LOWER(description), 'i', '')) AS i_count,
    LENGTH(LOWER(description)) - LENGTH(REPLACE(LOWER(description), 'o', '')) AS o_count,
    LENGTH(LOWER(description)) - LENGTH(REPLACE(LOWER(description), 'u', '')) AS u_count

FROM film;

#Each REPLACE() removes one vowel from the description.
#The length difference gives how many times that vowel appeared.

#4. Payments Made by Each Customer — Month Wise

#This query shows total payment made by each customer for every month.

SELECT 
    customer_id,
    YEAR(payment_date) AS payment_year,
    MONTH(payment_date) AS payment_month,
    SUM(amount) AS total_payment
FROM payment
GROUP BY customer_id, YEAR(payment_date), MONTH(payment_date)
ORDER BY customer_id, payment_year, payment_month;

#YEAR() and MONTH() extract year and month from payment date.
#SUM(amount) calculates total amount paid by each customer monthly.

#4. Payments Made by Each Customer — Year Wise

#This query shows total yearly payment made by each customer.

SELECT 
    customer_id,
    YEAR(payment_date) AS payment_year,
    SUM(amount) AS total_payment
FROM payment
GROUP BY customer_id, YEAR(payment_date)
ORDER BY customer_id, payment_year;

#The payments are grouped by customer_id and year.
#SUM(amount) gives the total amount paid in that year.

#4. Payments Made by Each Customer — Week Wise

#This query shows total payment made by each customer week by week.

SELECT 
    customer_id,
    YEAR(payment_date) AS payment_year,
    WEEK(payment_date) AS payment_week,
    SUM(amount) AS total_payment
FROM payment
GROUP BY customer_id, YEAR(payment_date), WEEK(payment_date)
ORDER BY customer_id, payment_year, payment_week;

#WEEK(payment_date) extracts week number.
#SUM(amount) calculates total payment by each customer weekly.

# 5.Check Whether Given Year Is Leap Year

#This query checks whether a hardcoded year is leap year or not without using any table.

SELECT 
    2024 AS given_year,
    CASE
        WHEN MOD(2024, 400) = 0 THEN 'Leap Year'
        WHEN MOD(2024, 100) = 0 THEN 'Not Leap Year'
        WHEN MOD(2024, 4) = 0 THEN 'Leap Year'
        ELSE 'Not Leap Year'
    END AS leap_year_status;
    
#MOD() checks divisibility.
#A year is leap year if divisible by 400 or divisible by 4 but not by 100.

#6. Number of Days Remaining in Current Year

#This query calculates how many days are left from today until December 31 of the current year.

SELECT 
    CURDATE() AS today_date,
    DATEDIFF(
        CONCAT(YEAR(CURDATE()), '-12-31'),
        CURDATE()
    ) AS days_remaining;
    
    #CURDATE() gives today’s date.
#DATEDIFF() calculates the difference between December 31 and today.

#7. Quarter Number for Payment Dates

#This query displays payment dates with quarter numbers as Q1, Q2, Q3, or Q4.

SELECT 
    payment_id,
    customer_id,
    payment_date,
    CONCAT('Q', QUARTER(payment_date)) AS quarter_number
FROM payment;

#QUARTER(payment_date) returns quarter number from 1 to 4.
#CONCAT('Q', ...) changes it into Q1, Q2, Q3, Q4.

#8. Age in Years, Months, and Days

#This query calculates exact age from your date of birth until today.

SELECT
    '2002-08-20' AS date_of_birth,

    TIMESTAMPDIFF(YEAR, '2002-08-20', CURDATE()) AS years,

    TIMESTAMPDIFF(MONTH, '2002-08-20', CURDATE()) % 12 AS months,

    DATEDIFF(
        CURDATE(),
        DATE_ADD(
            DATE_ADD(
                '2002-08-20',
                INTERVAL TIMESTAMPDIFF(YEAR, '2002-08-20', CURDATE()) YEAR
            ),
            INTERVAL TIMESTAMPDIFF(MONTH, '2002-08-20', CURDATE()) % 12 MONTH
        )
    ) AS days;
    
    #TIMESTAMPDIFF(YEAR) gives completed years.
#TIMESTAMPDIFF(MONTH) % 12 gives remaining months, and DATEDIFF() gives remaining days.
    