-- 7) (5pts) The names and sid’s of all non-undergraduate students enrolled in course
-- “database”, order by sid. (“non-undergraduate students” means the major
-- degrees of these students are MS or PhD levels)
SELECT s.sid, s.name
FROM Students s
JOIN register r ON s.sid = r.sid
JOIN Courses c ON r.course_number = c.cnumber
JOIN Major m ON s.sid = m.sid
WHERE c.cname = 'database' AND m.level IN ('MS', 'PhD')
ORDER BY s.sid;