/* 1.Which movies contributed the most/least to revenue gain? */

SELECT fm.rating AS genre,
                    SUM (pmt. amount) AS total_revenues
FROM payment AS pmt
JOIN rental AS rent ON pmt.rental_id =rent.rental_id
JOIN inventory AS inv ON rent.inventory_id = inv.inventory_id
JOIN film AS fm ON fm.film_id = inv.film_id
GROUP BY genre
ORDER BY total_revenus DESC;				
					
/* 2.What was the average rental duration for all videos? */

SELECT MIN (rental_duration) AS min_rental_duration,
                    MAX (rental_duration) AS max_rental_duration,
                    AVG (rental_duration) AS avg_rental_duration,
                    COUNT (rental_duration) AS count_rental_duration
FROM film;

/* 3.Which countries are Rockbuster customers based in? */

SELECT cnty.country,
               COUNT (customer_id) AS cust_customer
FROM customer AS cust
JOIN address AS addr ON cust.address_id= addr.address_id
JOIN city AS cty ON addr.city_id = cty.city_id
JOIN country AS cnty ON cty.country_id = cnty.country_id
GROUP BY cnty.country
ORDER BY cust_customer DESC；							

							
/* 4.Where are customers with a high lifetime value based? */							
							
WITH top_10_countries AS (
SELECT cnty.country,
            COUNT (customer_id) AS cust_customer
FROM customer AS cust
JOIN address AS addr ON cust.address_id= addr.address_id
JOIN city AS cty ON addr.city_id = cty.city_id
JOIN country AS cnty ON cty.country_id = cnty.country_id
GROUP BY cnty.country
ORDER BY cust_customer DESC
LIMIT 10
),
        top_10_cities AS (
SELECT cnty1.country,
                cty1.city,
                COUNT (customer_id) AS cust1_customer
FROM customer AS cust1
JOIN address AS addr1 ON cust1.address_id = addr1.address_id
JOIN city AS cty1 ON addr1.city_id = cty1.city_id
JOIN country AS cnty1 ON cty1.country_id = cnty1.country_id
WHERE cnty1.country IN (SELECT country FROM top_10_countries)
GROUP BY cnty1.country,cty1.city
ORDER BY cust1_customer DESC
LIMIT 10)

SELECT cust2.customer_id, 
                cust2.first_name, 
                cust2.last_name,
                cnty2.country,
                cty2.city,
                SUM (pmt.amount) AS total_amount_paid
FROM payment AS pmt
JOIN customer AS cust2 ON pmt.customer_id = cust2.customer_id
JOIN address AS addr2 ON cust2.address_id = addr2.address_id
JOIN city AS cty2 ON addr2.city_id = cty2.city_id
JOIN country AS cnty2 ON cty2.country_id = cnty2.country_id
WHERE  cnty2.country IN (SELECT country FROM top_10_countries)
AND cty2.city IN (SELECT city FROM top_10_cities)
GROUP BY cust2.customer_id, cust2.first_name, cust2.last_name,
                      cnty2.country,cty2.city
ORDER BY total_amount_paid DESC
LIMIT 5;


/* 5.Do sales figures vary between geographic regions */							
							
SELECT cnty3.country,
       COUNT(DISTINCT cu.customer_id) AS customer_count,
       SUM(pay.amount) AS total_payment
FROM customer AS cu
INNER JOIN address AS addr3 ON cu.address_id = addr3.address_id
INNER JOIN city AS cty3 ON addr3.city_id = cty3.city_id
INNER JOIN country AS cnty3 ON cty3.country_id = cnty3.country_id
INNER JOIN payment AS pay ON cu.customer_id = pay.customer_id
GROUP BY cnty3.country
ORDER BY customer_count DESC,
			total_payment DESC								
									
									
									
									
									
									
									
									
									
									
									
									
									
									
									
									
									
									
									
									
									
									
																
							
							
							
							
							
							
							
							
							
							
							
							
							
							
							
							
							
							
							
							
							
							
							
							
							
							
							
							
							
							
							
							
							
							
							
							
							
							
							
							
							
							
							
							
														
							
							
							

						
						
						
						
						
						
						
						
						
						
						
						
						
						
						
						
					
					
					
					
					
					
					
					
