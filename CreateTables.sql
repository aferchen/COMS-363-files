CREATE TABLE Students(
	ssn int,
	sid int,
	name varchar(20),
	gender varchar(1),
	dob varchar(10),
	c_addr varchar(20),
	c_phone varchar(20),
	p_addr varchar(20),
	p_phone varchar(10),
	UNIQUE (sid),
	PRIMARY KEY (ssn)
);
CREATE TABLE Departments(
	dname varchar(50),
	dcode int,
	phone varchar(10),
	college varchar(20),
	PRIMARY KEY (dcode)
	UNIQUE (dname)
);
CREATE TABLE Degrees(
	dgname varchar(50),
	level varchar(5),
	department_code int,
	PRIMARY KEY(dgname, level)
	FOREIGN KEY (department_code) REFERENCES departments (department_code)
);CREATE TABLE Courses(
	cname varchar(50),
	cnumber int,
	description varchar(50),
	credithours int,
	level varchar(20),
	department_code int,
	PRIMARY KEY (cnumber)
	FOREIGN KEY (department_code) REFERENCES departments (department_code)
);CREATE TABLE register(
	sid int,
	course_number int,
	regtime varchar(20),
	grade int,
	PRIMARY KEY (sid, course_number),
	FOREIGN KEY (sid) REFERENCES Students (sid),
	FOREIGN KEY (course_number) REFERENCES Courses (number)
);
CREATE TABLE Major(
	sid int,
	name varchar(50),
	level varchar(5),
	PRIMARY KEY(sid, name, level),
	FOREIGN KEY (sid) REFERENCES Students (sid),
	FOREIGN KEY (name, level) REFERENCES Degrees (name, level)
);
CREATE TABLE Minor(
	sid int,
	name varchar(50),
	level varchar(5),
	PRIMARY KEY(sid, name, level),
	FOREIGN KEY (sid) REFERENCES Students (sid),
	FOREIGN KEY (name, level) REFERENCES Degrees (name, level)
);