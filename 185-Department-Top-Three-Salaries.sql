WITH temp AS (
    SELECT 
        d.name AS Department,
        e.name AS Employee,
        e.salary AS Salary
    FROM Department d
    JOIN Employee e ON e.departmentId = d.id
),
temp2 AS (
    SELECT 
        Department, 
        Employee, 
        Salary, 
        DENSE_RANK() OVER (PARTITION BY Department ORDER BY Salary DESC) AS x
    FROM temp
)
SELECT Department, Employee, Salary
FROM temp2
WHERE x <= 3;