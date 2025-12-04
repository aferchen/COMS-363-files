-- 5) (5pts) All degree names and levels offered by the department Computer Science,
-- order by degree level
Select d.dgname, d.level
From Degrees d
JOIN Departments dps ON d.department_code = dps.dcode
Where dps.dname = "Computer Science"
ORDER BY d.level;