SELECT COUNT(gender)
FROM Students s
JOIN Major m ON s.sid = m.sid
JOIN Minor mi ON s.sid = mi.sid
WHERE s.gender = 'F' AND (m.name = 'Software Engineering' OR mi.name = 'Software Engineering');