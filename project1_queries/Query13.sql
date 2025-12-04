SELECT d.dgname, d.level, COUNT(s.sid) AS num_students
FROM Degrees d
LEFT JOIN Major m ON d.dgname = m.name AND d.level = m.level
LEFT JOIN Minor mi ON d.dgname = mi.name AND d.level = mi.level
LEFT JOIN Students s ON s.sid = m.sid OR s.sid = mi.sid
GROUP BY d.dgname, d.level
HAVING COUNT(s.sid) = (
    SELECT MAX(cnt)
    FROM (
        SELECT COUNT(s2.sid) AS cnt
        FROM Degrees d2
        LEFT JOIN Major m2 ON d2.dgname = m2.name AND d2.level = m2.level
        LEFT JOIN Minor mi2 ON d2.dgname = mi2.name AND d2.level = mi2.level
        LEFT JOIN Students s2 ON s2.sid = m2.sid OR s2.sid = mi2.sid
        GROUP BY d2.dgname, d2.level
    ) AS sub
)
ORDER BY d.dgname;