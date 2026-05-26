########## TRAINING ASSIGNMENT - 3
########## DATABASE: SAKILA

USE sakila;


##### 1. Display all customer details who have made more than 5 payments.

# customer table stores customer details.
# payment table stores payment details.
# GROUP BY groups payments by customer, and HAVING filters customers
# who made more than 5 payments.


SELECT c.*
FROM customer c
JOIN payment p
ON c.customer_id = p.customer_id
GROUP BY c.customer_id
HAVING COUNT(p.payment_id) > 5;


# Description:
# This query finds customers who have paid more than 5 times.
# We join customer and payment tables using customer_id.

# Explanation:
# GROUP BY groups payments customer-wise.
# HAVING COUNT(payment_id) > 5 filters only customers with more than 5 payments.

##### 2. Find the names of actors who have acted in more than 10 films.

# This query finds actors who acted in more than 10 films.
# actor table has actor names and film_actor connects actors with films.

# JOIN combines actor and film_actor.
# COUNT(film_id) counts films for each actor.
# HAVING filters actors with film count greater than 10.


SELECT a.actor_id,
       a.first_name,
       a.last_name,
       COUNT(fa.film_id) AS total_films
FROM actor a
JOIN film_actor fa
ON a.actor_id = fa.actor_id
GROUP BY a.actor_id, a.first_name, a.last_name
HAVING COUNT(fa.film_id) > 10;

######### 3. Find the names of customers who never made a payment.

# This query finds customers who do not have any payment record.
# LEFT JOIN keeps all customers even if they have no payment.

# If payment_id is NULL, it means no matching payment exists.
# This is useful to find customers with missing payment history.

SELECT c.customer_id,
       c.first_name,
       c.last_name
FROM customer c
LEFT JOIN payment p
ON c.customer_id = p.customer_id
WHERE p.payment_id IS NULL;

######### 4. List all films whose rental rate is higher than average rental rate.

# This query finds films that cost more than the average rental rate.
# It uses a subquery to calculate average rental rate.

# Inner query calculates AVG(rental_rate).
# Outer query displays films where rental_rate is greater than average.


SELECT film_id,
       title,
       rental_rate
FROM film
WHERE rental_rate > (
    SELECT AVG(rental_rate)
    FROM film
);

########### 5. List the titles of films that were never rented.

# This query finds films that have no rental record.
# film connects to inventory, and inventory connects to rental.

# LEFT JOIN keeps all films.
# WHERE rental_id IS NULL shows films that were never rented.


SELECT f.film_id,
       f.title
FROM film f
LEFT JOIN inventory i
ON f.film_id = i.film_id
LEFT JOIN rental r
ON i.inventory_id = r.inventory_id
WHERE r.rental_id IS NULL;

########### # 6. Display customers who rented films in the same month as customer ID 5.

# This query finds customers who rented films in the same rental month
# as customer with ID 5.

# Inner query gets rental months of customer_id = 5.
# Outer query finds other customers with matching rental months.
# DISTINCT removes duplicate customer rows.

SELECT DISTINCT c.customer_id,
       c.first_name,
       c.last_name
FROM customer c
JOIN rental r
ON c.customer_id = r.customer_id
WHERE MONTH(r.rental_date) IN (
    SELECT MONTH(rental_date)
    FROM rental
    WHERE customer_id = 5
);


########## 7. Find staff members who handled payment greater than average payment.

# This query finds staff who handled payments above average amount.
# staff table stores staff details and payment table stores payment details.

# Inner query calculates AVG(amount).
# Outer query returns staff linked with payments greater than average.
# DISTINCT avoids duplicate staff rows.


SELECT DISTINCT s.staff_id,
       s.first_name,
       s.last_name
FROM staff s
JOIN payment p
ON s.staff_id = p.staff_id
WHERE p.amount > (
    SELECT AVG(amount)
    FROM payment
);


########### # 8. Show title and rental duration of films whose rental duration
# is greater than average rental duration.

# This query finds films rented for longer duration than average.
# It compares each film rental_duration with average rental_duration.

# Inner query calculates average rental_duration.
# Outer query returns films greater than that average.

SELECT title,
       rental_duration
FROM film
WHERE rental_duration > (
    SELECT AVG(rental_duration)
    FROM film
);

########### 9. Find customers who have same address as customer ID 1.

# This query finds customers living at the same address as customer ID 1.
# It compares address_id values.

# Inner query gets address_id of customer_id = 1.
# Outer query finds customers with same address_id.
# customer_id <> 1 removes customer 1 from result.

# Output:
# customer_id | first_name | last_name | address_id
# ============================================================

SELECT customer_id,
       first_name,
       last_name,
       address_id
FROM customer
WHERE address_id = (
    SELECT address_id
    FROM customer
    WHERE customer_id = 1
)
AND customer_id <> 1;


################# 10. List all payments greater than average payment amount.

# This query displays payments where amount is above average payment.
# It uses subquery to calculate average payment amount.

# Inner query calculates AVG(amount).
# Outer query returns payment records where amount is greater than average.


SELECT payment_id,
       customer_id,
       staff_id,
       rental_id,
       amount,
       payment_date
FROM payment
WHERE amount > (
    SELECT AVG(amount)
    FROM payment
);
