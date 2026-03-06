-- Track names with a length longer than the average song length.
SELECT name, milliseconds 
FROM track
WHERE milliseconds > (SELECT AVG(milliseconds) FROM track)
ORDER BY milliseconds DESC;