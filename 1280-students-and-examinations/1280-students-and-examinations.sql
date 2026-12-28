# Write your MySQL query statement below
Select S.student_id , S.student_name , Su.subject_name , count(E.subject_name) as attended_exams
from Students as S
CROSS JOIN Subjects AS Su
LEFT JOIN Examinations as E
on S.student_id = E.student_id
AND Su.subject_name = E.subject_name
GROUP BY
    S.student_id,
    S.student_name,
    Su.subject_name
ORDER BY
    S.student_id,
    Su.subject_name;

