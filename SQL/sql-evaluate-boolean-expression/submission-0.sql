-- Write your query below
SELECT B.left_operand, B.operator, B.right_operand, CASE B.operator WHEN '>' THEN B.left_operand_value > B.right_operand_value
WHEN '<' THEN B.left_operand_value < B.right_operand_value
WHEN '=' THEN B.left_operand_value = B.right_operand_value
END
AS value FROM (SELECT *, (SELECT value FROM variables WHERE name = A.left_operand) AS left_operand_value, (SELECT value FROM variables WHERE name = A.right_operand) AS right_operand_value FROM expressions A) B