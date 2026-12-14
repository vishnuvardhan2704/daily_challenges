CREATE FUNCTION getNthHighestSalary(N INT) RETURNS INT
BEGIN
  RETURN (
      # Write your MySQL query statement below.
      with temp as  (
        select salary, dense_rank() over(order by salary desc)  as rnk from Employee
      )
      select distinct salary from temp where rnk = N 

  );
END