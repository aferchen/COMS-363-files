SELECT m.name, m.level, COUNT(m.sid) AS num_students
FROM Major m
JOIN Students s ON s.sid = m.sid
GROUP BY m.name, m.level
HAVING COUNT(m.sid) = (
    SELECT MAX(count_per_major)
    FROM (
        SELECT COUNT(sid) AS count_per_major
        FROM Major
        GROUP BY name, level
    ) AS counts
)
ORDER BY m.name;