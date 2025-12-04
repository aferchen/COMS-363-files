SELECT c.cnumber, c.cname, COUNT(r.sid) AS num_students
FROM Courses c
LEFT JOIN register r ON c.cnumber = r.course_number
GROUP BY c.cnumber, c.cname
ORDER BY c.cnumber;