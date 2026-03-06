-- Who are the most popular artists? (By sales)
SELECT art.name, COUNT(il.invoice_line_id) AS total_sales
FROM artist art
JOIN albm alb ON art.artist_id = alb.artist_id
JOIN track t ON alb.album_id = t.album_id
JOIN invoice_line il ON t.track_id = il.track_id
GROUP BY 1
ORDER BY total_sales DESC
LIMIT 5;