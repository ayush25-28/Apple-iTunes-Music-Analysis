-- Who is the Senior most employee based on job title?
SELECT first_name, last_name, title, levels 
FROM employee 
ORDER BY levels DESC 
LIMIT 1;
