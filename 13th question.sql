-- Which is the most popular song?
SELECT t.name, COUNT(il.track_id) AS purchase_count
FROM track t
JOIN invoice_line il ON t.track_id = il.track_id
GROUP BY 1
ORDER BY purchase_count DESC
LIMIT 1;