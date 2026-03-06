-- Top customer for each country by amount spent.
WITH Customer_with_country AS (
    SELECT c.customer_id, first_name, last_name, billing_country, SUM(total) AS total_spending,
    ROW_NUMBER() OVER(PARTITION BY billing_country ORDER BY SUM(total) DESC) AS RowNo 
    FROM invoice i
    JOIN customer c ON c.customer_id = i.customer_id
    GROUP BY 1, 2, 3, 4
)
SELECT * FROM Customer_with_country WHERE RowNo <= 1;