-- 9) (5pts) The name, sid and SSN of the students whose name is between “Amy”
-- and “Gail”, order by name
SELECT s.name, s.sid, s.SSN
FROM Students s
WHERE s.name BETWEEN "Amy" AND "Gail"
ORDER BY s.name;