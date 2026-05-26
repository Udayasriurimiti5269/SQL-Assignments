USE sakila;
SELECT *
FROM customer
WHERE first_name LIKE 'J%'
AND active = 1;

# 1. Customers whose first name starts with J and are active
SELECT *
FROM customer
WHERE first_name LIKE 'J%'
AND active = 1;


# 2. Films where title contains ACTION or description contains WAR
SELECT *
FROM film
WHERE title LIKE '%ACTION%'
OR description LIKE '%WAR%';

# 3. Customers whose last name is not SMITH and first name ends with a
SELECT *
FROM customer
WHERE last_name <> 'SMITH'
AND first_name LIKE '%a';

# 4. Get films where rental_rate is greater than 3.0
# and replacement_cost is not null.
# > is used for greater than condition.
# IS NOT NULL checks that value is available.

SELECT *
FROM film
WHERE rental_rate > 3.0
AND replacement_cost IS NOT NULL;

# 5. Count how many active customers exist in each store.
# WHERE filters only active customers.
# GROUP BY store_id groups customers store-wise.
# COUNT(*) counts customers in each store.

SELECT store_id,
       COUNT(*) AS active_customer_count
FROM customer
WHERE active = 1
GROUP BY store_id;

# 6. Show distinct film ratings available in film table.
# DISTINCT removes duplicate values.
# This shows each rating only once.
SELECT DISTINCT rating
FROM film;

# 7. Find number of films for each rental_duration
# where average length is more than 100 minutes.
# GROUP BY groups films by rental_duration.
# HAVING filters grouped results after aggregation.

SELECT rental_duration,
       COUNT(*) AS film_count,
       AVG(length) AS average_length
FROM film
GROUP BY rental_duration
HAVING AVG(length) > 100;

# 8. List payment dates and total amount paid per date,
# only include days where more than 100 payments were made.
# DATE(payment_date) extracts only date from timestamp.
# SUM(amount) gives total payment amount for each date.
# HAVING COUNT(*) > 100 filters days with more than 100 payments.

SELECT DATE(payment_date) AS payment_date,
       SUM(amount) AS total_amount_paid,
       COUNT(*) AS total_payments
FROM payment
GROUP BY DATE(payment_date)
HAVING COUNT(*) > 100;

# 9. Find customers whose email address is NULL
# or ends with '.org'.
# IS NULL checks missing email values.
# LIKE '%.org' checks emails ending with .org.

SELECT *
FROM customer
WHERE email IS NULL
OR email LIKE '%.org';

# 10. List films with rating PG or G,
# ordered by rental_rate in descending order.
# IN is used to check multiple values.
# ORDER BY DESC sorts highest to lowest.

SELECT *
FROM film
WHERE rating IN ('PG', 'G')
ORDER BY rental_rate DESC;

# 11. Count films for each length where film title starts with T
# and the count is more than 5.
# WHERE title LIKE 'T%' filters titles starting with T.
# GROUP BY length groups same-length films together.
# HAVING COUNT(*) > 5 filters only groups with more than 5 films.

SELECT length,
       COUNT(*) AS film_count
FROM film
WHERE title LIKE 'T%'
GROUP BY length
HAVING COUNT(*) > 5;

# 12. List actors who have appeared in more than 10 films.
# actor table stores actor details.
# film_actor table connects actors with films.
# JOIN combines actor and film_actor using actor_id.

SELECT a.actor_id,
       a.first_name,
       a.last_name,
       COUNT(fa.film_id) AS total_films
FROM actor a
JOIN film_actor fa
ON a.actor_id = fa.actor_id
GROUP BY a.actor_id, a.first_name, a.last_name
HAVING COUNT(fa.film_id) > 10;

# 13. Find top 5 films with highest rental rates
# and longest lengths combined.
# ORDER BY rental_rate DESC sorts highest rental rate first.
# length DESC sorts longest films next.
# LIMIT 5 returns only top 5 records.

SELECT film_id,
       title,
       rental_rate,
       length
FROM film
ORDER BY rental_rate DESC,
         length DESC
LIMIT 5;

# 14. Show all customers with total number of rentals made,
# ordered from most to least rentals.
# LEFT JOIN keeps all customers even if they have no rentals.
# COUNT(r.rental_id) counts rentals for each customer.
# ORDER BY DESC shows highest rental count first.

SELECT c.customer_id,
       c.first_name,
       c.last_name,
       COUNT(r.rental_id) AS total_rentals
FROM customer c
LEFT JOIN rental r
ON c.customer_id = r.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_rentals DESC;

# 15. List film titles that have never been rented.
# film connects to inventory using film_id.
# inventory connects to rental using inventory_id.
# WHERE r.rental_id IS NULL means no rental record exists.

SELECT f.film_id,
       f.title
FROM film f
LEFT JOIN inventory i
ON f.film_id = i.film_id
LEFT JOIN rental r
ON i.inventory_id = r.inventory_id
WHERE r.rental_id IS NULL;
