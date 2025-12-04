-- 8) (5pts) The name, sid and SSN of the students whose name contains letter “n” or
-- “N”, order by sid
SELECT s.name, s.sid, s.ssn
FROM Students s
WHERE s.name LIKE '%n%' AND s.name LIKE '%N%'
ORDER BY s.sid;