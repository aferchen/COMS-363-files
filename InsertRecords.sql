LOAD DATA LOCAL INFILE '/Users/alecferchen/Desktop/363_submits/project1_data/students.csv'
INTO TABLE Students
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(sid, ssn, name, gender, dob, c_addr, c_phone, p_addr, p_phone);

LOAD DATA LOCAL INFILE '/Users/alecferchen/Desktop/363_submits/project1_data/departments.csv'
INTO TABLE Departments
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(dcode, dname, phone ,college);

LOAD DATA LOCAL INFILE '/Users/alecferchen/Desktop/363_submits/project1_data/degrees.csv'
INTO TABLE Degrees
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(dgname, level, department_code);

LOAD DATA LOCAL INFILE '/Users/alecferchen/Desktop/363_submits/project1_data/major.csv'
INTO TABLE Major
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(sid, name, level);

LOAD DATA LOCAL INFILE '/Users/alecferchen/Desktop/363_submits/project1_data/minor.csv'
INTO TABLE Minor
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(sid, name, level);

LOAD DATA LOCAL INFILE '/Users/alecferchen/Desktop/363_submits/project1_data/courses.csv'
INTO TABLE Courses
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(cnumber, cname, description, credithours, level, department_code);

LOAD DATA LOCAL INFILE '/Users/alecferchen/Desktop/363_submits/project1_data/register.csv'
INTO TABLE Register
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(sid, course_number, regtime, grade);