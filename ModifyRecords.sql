-- Change the name of the student with ssn = 144673371 to Frank
-- 2) Change the major of the student with ssn = 144673371 to Computer Science, Master.
-- 3) Delete all registration records that were in “Summer2024”
UPDATE Students
SET name = "Frank"
WHERE ssn = 144673371;

-- Change the major of the student with ssn = 144673371 to Computer Science, Master.
UPDATE Major
SET name = 'Computer Science', level = 'MS'
WHERE sid = (
	SELECT sid
    FROM Students
    WHERE ssn = 144673371
);

DELETE FROM register
WHERE (sid, course_number) IN (
    SELECT * FROM (
        SELECT sid, course_number
        FROM register
        WHERE regtime = 'Summer2024'
    ) AS del
);