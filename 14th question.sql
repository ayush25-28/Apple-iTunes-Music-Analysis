-- What are the average prices of different types of music (Genres)?
SELECT g.name, AVG(t.unit_price) AS avg_price
FROM genre g
JOIN track t ON g.genre_id = t.genre_id
GROUP BY 1;