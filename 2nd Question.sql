-- @2 Which countries have the most Invoices?
SELECT billing_country, COUNT(*) AS invoice_count 
FROM invoice 
GROUP BY billing_country 
ORDER BY invoice_count DESC;