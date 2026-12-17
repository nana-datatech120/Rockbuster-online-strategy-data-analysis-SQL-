/* Which movies contributed the most/least to revenue gain? */

SELECT fm.rating AS genre,
                    SUM (pmt. amount) AS total_revenus
FROM payment AS pmt
JOIN rental AS rent ON pmt.rental_id =rent.rental_id
JOIN inventory AS inv ON rent.inventory_id = inv.inventory_id
JOIN film AS fm ON fm.film_id = inv.film_id
GROUP BY genre
ORDER BY total_revenus DESC;				
					
					
					
					
					
					
					
					
					
					
