# Write your MySQL query statement below
Select M1.machine_id ,Round(avg(M2.timestamp-M1.timestamp),3) as processing_time
from Activity as M1
JOIN Activity as M2
on M1.machine_id = M2.machine_id
AND M1.process_id = M2.process_id
AND M1.activity_type = "start"
AND M2.activity_type = "end"
Group By M1.machine_id;