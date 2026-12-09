-- Write your query below
    SELECT A.first_name, A.last_name, B.city, B.state FROM person A LEFT JOIN address B ON A.person_id = B.person_id 