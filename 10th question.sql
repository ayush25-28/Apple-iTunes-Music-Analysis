-- Most popular music Genre for each country.
WITH popular_genre AS (
    SELECT COUNT(il.quantity) AS purchases, c.country, g.name, g.genre_id, 
    ROW_NUMBER() OVER(PARTITION BY c.country ORDER BY COUNT(il.quantity) DESC) AS RowNo 
    FROM invoice_line il
    JOIN invoice i ON i.invoice_id = il.invoice_id
    JOIN customer c ON c.customer_id = i.customer_id
    JOIN track t ON t.track_id = il.track_id
    JOIN genre g ON g.genre_id = t.genre_id
    GROUP BY 2, 3, 4
)
SELECT * FROM popular_genre WHERE RowNo <= 1;