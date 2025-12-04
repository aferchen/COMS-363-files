-- 6) (5pts) The sid and names of all students who have a minor, order by student sid
SELECT s.sid, s.name
From Students s
Join Minor m ON m.sid = s.sid
ORDER BY s.sid