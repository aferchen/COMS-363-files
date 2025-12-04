SELECT c.cnumber, c.cname
FROM Courses c
JOIN Departments d ON c.department_code = d.dcode
ORDER BY c.cnumber;