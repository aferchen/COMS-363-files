SELECT m.name, m.level
FROM Students s
JOIN Major m ON s.sid = m.sid
WHERE s.name = 'Julie';