-- Which city has the best customers (highest revenue)?
SELECT billing_city, SUM(total) AS total_revenue 
FROM invoice 
GROUP BY billing_city 
ORDER BY total_revenue DESC 
LIMIT 1;