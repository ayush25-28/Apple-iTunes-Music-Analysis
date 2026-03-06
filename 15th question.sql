-- What are the most popular countries for music purchases?
SELECT billing_country, SUM(total) AS total_revenue
FROM invoice
GROUP BY 1
ORDER BY total_revenue DESC;