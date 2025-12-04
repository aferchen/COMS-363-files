-- 4)The name of the students enrolled in Fall2022 semester.
SELECT s.name
FROM Students s
JOIN register r ON s.sid = r.sid
WHERE r.regtime = 'Fall2022';