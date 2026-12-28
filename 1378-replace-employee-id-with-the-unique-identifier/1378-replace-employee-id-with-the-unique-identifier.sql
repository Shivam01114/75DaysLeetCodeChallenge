# Write your MySQL query statement below
Select U.unique_id,E.name from Employees as E
LEFT JOIN EmployeeUNI as U
ON U.id = E.id;