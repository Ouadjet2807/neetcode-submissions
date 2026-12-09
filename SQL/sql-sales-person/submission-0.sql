-- Write your query below
SELECT name FROM sales_person WHERE sales_id NOT IN (SELECT sales_id FROM orders A INNER JOIN company B ON A.com_id = B.com_id WHERE B.name = 'CRIMSON')