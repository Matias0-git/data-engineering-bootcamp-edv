SELECT
    employee_id,
    first_name,
    last_name,
    hire_date,
    RANK() OVER (ORDER BY hire_date ASC) AS Rank
FROM
    employees
ORDER BY
    Rank ASC;