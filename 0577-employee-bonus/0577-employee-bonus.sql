# Write your MySQL query statement below
Select E.name , B.bonus from Employee as E
LEFT JOIN Bonus as B
on E.empID = B.empID
where bonus < 1000 OR B.bonus is null;