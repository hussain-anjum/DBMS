create database university;
use university;

CREATE TABLE classroom (
    building VARCHAR(15),
    room_number VARCHAR(7),
    capacity INTEGER,
    PRIMARY KEY (building, room_number)
);

INSERT INTO classroom (building, room_number, capacity) VALUES
('Packard', '101', 500),
('Painter', '514', 10),
('Taylor', '3128', 70),
('Watson', '100', 30),
('Watson', '120', 50);

SELECT * FROM classroom;

CREATE TABLE department (
    dept_name VARCHAR(20) PRIMARY KEY,
    building VARCHAR(15),
    budget NUMERIC(12,2)
);

INSERT INTO department (dept_name, building, budget) VALUES
('Biology', 'Watson', 90000),
('Comp.Sci.', 'Taylor', 100000),
('Elec.Eng.', 'Painter', 85000),
('Finance', 'Packard', 120000),
('History', 'Painter', 50000),
('Music', 'Watson', 80000),
('Physics', 'Taylor', 70000);

SELECT * FROM department;

CREATE TABLE course (
    course_id VARCHAR(7) PRIMARY KEY,
    title VARCHAR(50),
    dept_name VARCHAR(20),
    credits NUMERIC(2,0),
    FOREIGN KEY (dept_name) REFERENCES department(dept_name)
);

INSERT INTO course (course_id, title, dept_name, credits) VALUES
('BIO-101', 'Intro.toBiology', 'Biology', 4),
('BIO-301', 'Genetics', 'Biology', 4),
('BIO-399', 'ComputationalBiology', 'Biology', 3),
('CS-101', 'Intro.toComputerScience', 'Comp.Sci.', 4),
('CS-190', 'GameDesign', 'Comp.Sci.', 4),
('CS-315', 'Robotics', 'Comp.Sci.', 3),
('CS-319', 'ImageProcessing', 'Comp.Sci.', 3),
('CS-347', 'DatabaseSystemConcepts', 'Comp.Sci.', 3),
('EE-181', 'Intro.toDigitalSystems', 'Elec.Eng.', 3),
('FIN-201', 'InvestmentBanking', 'Finance', 3),
('HIS-351', 'WorldHistory', 'History', 3),
('MU-199', 'MusicVideoProduction', 'Music', 3),
('PHY-101', 'PhysicalPrinciples', 'Physics', 4);

SELECT * FROM course;

CREATE TABLE instructor (
    ID VARCHAR(5) PRIMARY KEY,
    name VARCHAR(20) NOT NULL,
    dept_name VARCHAR(20),
    salary NUMERIC(8,2),
    FOREIGN KEY (dept_name) REFERENCES department(dept_name)
);

INSERT INTO instructor (ID, name, dept_name, salary) VALUES
(10101, 'Srinivasan', 'Comp.Sci.', 65000),
(12121, 'Wu', 'Finance', 90000),
(15151, 'Mozart', 'Music', 40000),
(22222, 'Einstein', 'Physics', 95000),
(32343, 'ElSaid', 'History', 60000),
(33456, 'Gold', 'Physics', 87000),
(45565, 'Katz', 'Comp.Sci.', 75000),
(58583, 'Califieri', 'History', 62000),
(76543, 'Singh', 'Finance', 80000),
(76766, 'Crick', 'Biology', 72000),
(83821, 'Brandt', 'Comp.Sci.', 92000),
(98345, 'Kim', 'Elec.Eng.', 80000);

SELECT * FROM instructor;

CREATE TABLE section (
    course_id VARCHAR(8),
    sec_id VARCHAR(6),
    semester VARCHAR(6),
    year NUMERIC(4,0),
    building VARCHAR(15),
    room_number VARCHAR(7),
    time_slot_id VARCHAR(4),
    PRIMARY KEY (course_id, sec_id, semester, year),
    FOREIGN KEY (course_id) REFERENCES course(course_id)
);

INSERT INTO section (course_id, sec_id, semester, year, building, room_number, time_slot_id) VALUES
('BIO-101', '1', 'Summer', 2017, 'Painter', '514', 'B'),
('BIO-301', '1', 'Summer', 2018, 'Painter', '514', 'A'),
('CS-101', '1', 'Fall', 2017, 'Packard', '101', 'H'),
('CS-101', '1', 'Spring', 2018, 'Packard', '101', 'F'),
('CS-190', '1', 'Spring', 2017, 'Taylor', '3128', 'E'),
('CS-190', '2', 'Spring', 2017, 'Taylor', '3128', 'A'),
('CS-315', '1', 'Spring', 2018, 'Watson', '120', 'D'),
('CS-319', '1', 'Spring', 2018, 'Watson', '100', 'B'),
('CS-319', '2', 'Spring', 2018, 'Taylor', '3128', 'C'),
('CS-347', '1', 'Fall', 2017, 'Taylor', '3128', 'A'),
('EE-181', '1', 'Spring', 2017, 'Taylor', '3128', 'C'),
('FIN-201', '1', 'Spring', 2018, 'Packard', '101', 'B'),
('HIS-351', '1', 'Spring', 2018, 'Painter', '514', 'C'),
('MU-199', '1', 'Spring', 2018, 'Packard', '101', 'D'),
('PHY-101', '1', 'Fall', 2017, 'Watson', '100', 'A');

SELECT * FROM section;

CREATE TABLE teaches (
    ID VARCHAR(5),
    course_id VARCHAR(8),
    sec_id VARCHAR(6),
    semester VARCHAR(6),
    year NUMERIC(4,0),
    PRIMARY KEY (ID, course_id, sec_id, semester, year),
    FOREIGN KEY (course_id, sec_id, semester, year) REFERENCES section(course_id, sec_id, semester, year),
    FOREIGN KEY (ID) REFERENCES instructor(ID)
);

INSERT INTO teaches (ID, course_id, sec_id, semester, year) VALUES
('10101', 'CS-101', '1', 'Fall', 2017),
('10101', 'CS-315', '1', 'Spring', 2018),
('10101', 'CS-347', '1', 'Fall', 2017),
('12121', 'FIN-201', '1', 'Spring', 2018),
('15151', 'MU-199', '1', 'Spring', 2018),
('22222', 'PHY-101', '1', 'Fall', 2017),
('32343', 'HIS-351', '1', 'Spring', 2018),
('45565', 'CS-101', '1', 'Spring', 2018),
('45565', 'CS-319', '1', 'Spring', 2018),
('76766', 'BIO-101', '1', 'Summer', 2017),
('76766', 'BIO-301', '1', 'Summer', 2018),
('83821', 'CS-190', '1', 'Spring', 2017),
('83821', 'CS-190', '2', 'Spring', 2017),
('83821', 'CS-319', '2', 'Spring', 2018),
('98345', 'EE-181', '1', 'Spring', 2017);

SELECT * FROM teaches;

CREATE TABLE student (
    ID VARCHAR(5) PRIMARY KEY,
    name VARCHAR(20) NOT NULL,
    dept_name VARCHAR(20),
    tot_cred NUMERIC(3,0),
    FOREIGN KEY (dept_name) REFERENCES department(dept_name)
);

INSERT INTO student (ID, name, dept_name, tot_cred) VALUES
('00128', 'Zhang', 'Comp.Sci.', 102),
('12345', 'Shankar', 'Comp.Sci.', 32),
('19991', 'Brandt', 'History', 80),
('23121', 'Chavez', 'Finance', 110),
('44553', 'Peltier', 'Physics', 56),
('45678', 'Levy', 'Physics', 46),
('54321', 'Williams', 'Comp.Sci.', 54),
('55739', 'Sanchez', 'Music', 38),
('70557', 'Snow', 'Physics', 0),
('76543', 'Brown', 'Comp.Sci.', 58),
('76653', 'Aoi', 'Elec.Eng.', 60),
('98765', 'Bourikas', 'Elec.Eng.', 98),
('98988', 'Tanaka', 'Biology', 120);

SELECT * FROM student;

CREATE TABLE takes (
    ID VARCHAR(5),
    course_id VARCHAR(8),
    sec_id VARCHAR(6),
    semester VARCHAR(6),
    year NUMERIC(4,0),
    grade VARCHAR(2),
    PRIMARY KEY (ID, course_id, sec_id, semester, year),
    FOREIGN KEY (course_id, sec_id, semester, year) REFERENCES section(course_id, sec_id, semester, year)
);

INSERT INTO takes (ID, course_id, sec_id, semester, year, grade) VALUES
('00128', 'CS-101', '1', 'Fall', 2017, 'A'),
('00128', 'CS-347', '1', 'Fall', 2017, 'A-'),
('12345', 'CS-101', '1', 'Fall', 2017, 'C'),
('12345', 'CS-190', '2', 'Spring', 2017, 'A'),
('12345', 'CS-315', '1', 'Spring', 2018, 'A'),
('12345', 'CS-347', '1', 'Fall', 2017, 'A'),
('19991', 'HIS-351', '1', 'Spring', 2018, 'B'),
('23121', 'FIN-201', '1', 'Spring', 2018, 'C+'),
('44553', 'PHY-101', '1', 'Fall', 2017, 'B-'),
('45678', 'CS-101', '1', 'Fall', 2017, 'F'),
('45678', 'CS-101', '1', 'Spring', 2018, 'B+'),
('45678', 'CS-319', '1', 'Spring', 2018, 'B'),
('54321', 'CS-101', '1', 'Fall', 2017, 'A-'),
('54321', 'CS-190', '2', 'Spring', 2017, 'B+'),
('55739', 'MU-199', '1', 'Spring', 2018, 'A-'),
('76543', 'CS-101', '1', 'Fall', 2017, 'A'),
('76543', 'CS-319', '2', 'Spring', 2018, 'C'),
('76653', 'EE-181', '1', 'Spring', 2017, 'C'),
('98765', 'CS-101', '1', 'Fall', 2017, 'C-'),
('98765', 'CS-315', '1', 'Spring', 2018, 'B'),
('98988', 'BIO-101', '1', 'Summer', 2017, 'A'),
('98988', 'BIO-301', '1', 'Summer', 2018, NULL);

SELECT * FROM takes;

CREATE TABLE advisor (
    s_ID VARCHAR(5),
    i_ID VARCHAR(5),
    PRIMARY KEY (s_ID, i_ID),
    FOREIGN KEY (i_ID) REFERENCES instructor(ID),
    FOREIGN KEY (s_ID) REFERENCES student(ID) ON DELETE CASCADE
);

INSERT INTO advisor (s_id, i_id) VALUES
('00128', '45565'),
('12345', '10101'),
('23121', '76543'),
('44553', '22222'),
('45678', '22222'),
('76543', '45565'),
('76653', '98345'),
('98765', '98345'),
('98988', '76766');

SELECT * FROM advisor;

CREATE TABLE timeslot (
    time_slot_id VARCHAR(4),
    day VARCHAR(1) CHECK (day IN ('M', 'T', 'W', 'R', 'F', 'S', 'U')),
    start_time TIME,
    end_time TIME,
    PRIMARY KEY (time_slot_id, day, start_time)
);

INSERT INTO timeslot (time_slot_id, day, start_time, end_time) VALUES
('A', 'M', '08:00', '08:50'),
('A', 'W', '08:00', '08:50'),
('A', 'F', '08:00', '08:50'),
('B', 'M', '09:00', '09:50'),
('B', 'W', '09:00', '09:50'),
('B', 'F', '09:00', '09:50'),
('C', 'M', '11:00', '11:50'),
('C', 'W', '11:00', '11:50'),
('C', 'F', '11:00', '11:50'),
('D', 'M', '13:00', '13:50'),
('D', 'W', '13:00', '13:50'),
('D', 'F', '13:00', '13:50'),
('E', 'T', '10:30', '11:45'),
('E', 'R', '10:30', '11:45'),
('F', 'T', '14:30', '15:45'),
('F', 'R', '14:30', '15:45'),
('G', 'M', '16:00', '16:50'),
('G', 'W', '16:00', '16:50'),
('G', 'F', '16:00', '16:50'),
('H', 'W', '10:00', '12:30');

SELECT * FROM timeslot;

CREATE TABLE prereq (
    course_id VARCHAR(8),
    prereq_id VARCHAR(8),
    PRIMARY KEY (course_id, prereq_id),
    FOREIGN KEY (course_id) REFERENCES course(course_id) ON DELETE CASCADE,
    FOREIGN KEY (prereq_id) REFERENCES course(course_id)
);

INSERT INTO prereq (course_id, prereq_id) VALUES
('BIO-301', 'BIO-101'),
('BIO-399', 'BIO-101'),
('CS-190', 'CS-101'),
('CS-315', 'CS-101'),
('CS-319', 'CS-101'),
('CS-347', 'CS-101'),
('EE-181', 'PHY-101');

SELECT * FROM prereq;

CREATE TABLE timeslot_hr_min (
    time_slot_id VARCHAR(4),
    day VARCHAR(1),
    start_hr NUMERIC(2) CHECK (start_hr >= 0 AND start_hr < 24),
    start_min NUMERIC(2) CHECK (start_min >= 0 AND start_min < 60),
    end_hr NUMERIC(2) CHECK (end_hr >= 0 AND end_hr < 24),
    end_min NUMERIC(2) CHECK (end_min >= 0 AND end_min < 60),
    PRIMARY KEY (time_slot_id, day, start_hr, start_min)
);

INSERT INTO timeslot_hr_min (time_slot_id, day, start_hr, start_min, end_hr, end_min) VALUES
('A', 'M', 8, 0, 8, 50),
('A', 'W', 8, 0, 8, 50),
('A', 'F', 8, 0, 8, 50),
('B', 'M', 9, 0, 9, 50),
('B', 'W', 9, 0, 9, 50),
('B', 'F', 9, 0, 9, 50),
('C', 'M', 11, 0, 11, 50),
('C', 'W', 11, 0, 11, 50),
('C', 'F', 11, 0, 11, 50),
('D', 'M', 13, 0, 13, 50),
('D', 'W', 13, 0, 13, 50),
('D', 'F', 13, 0, 13, 50),
('E', 'T', 10, 30, 11, 45),
('E', 'R', 10, 30, 11, 45),
('F', 'T', 14, 30, 15, 45),
('F', 'R', 14, 30, 15, 45),
('G', 'M', 16, 0, 16, 50),
('G', 'W', 16, 0, 16, 50),
('G', 'F', 16, 0, 16, 50),
('H', 'W', 10, 0, 12, 30);

SELECT * FROM timeslot_hr_min;


-- Query:
-- Chapter 3:

-- 1. Find the names of all instructors:
 select name
 from instructor;
 
 -- 2. Find the department names of all instructors, and remove duplicates
 select distinct dept_name
 from instructor;

-- 3. Find all instructors in Comp. Sci. dept
 select name
 from instructor
 where dept_name = 'Comp.Sci.';

-- 4. Find all instructors in Comp. Sci. dept with salary > 80000
 select name
 from instructor
 where dept_name = 'Comp.Sci.' and salary > 80000;
 
 -- 5. Find the Cartesian product instructor X teaches
 select *
 from instructor, teaches;

-- 6. Find the names of all instructors who have taught some course and the course_id
 select name, course_id
 from instructor , teaches
 where instructor.ID = teaches.ID;
 
 -- 6 no. By natural join
select name, course_id
from instructor natural join teaches;
 
-- Find the course ID, semester, year and title of each course offered by the Comp. Sci. department
 select section.course_id, semester, year, title
 from section, course
 where section.course_id = course.course_id and dept_name = 'Comp.Sci.';
 
 -- Find the names of instructors along with the the titles of courses that they teach
 select name, title
 from instructor natural join teaches, course
 where teaches.course_id = course.course_id;

-- 7. Find the names of all instructors in the Biology department who have taught some course and the course_id
 select name, course_id
 from instructor , teaches
 where instructor.ID = teaches.ID  and instructor.dept_name = 'Biology';

-- 8. Find the names of all instructors who have a higher salary than some instructor in 'Comp. Sci'.
 select distinct T.name
 from instructor as T, instructor as S
 where T.salary > S.salary and S.dept_name = 'Comp.Sci.';
 
 -- 9. Find the names of all instructors whose name includes the substring “ran”.
 select name
 from instructor
 where name like '%ran%';

-- 10. List in alphabetic order the names of all instructors 
select distinct name
from instructor
order by name desc;

-- 11. Find the names of all instructors with salary between $90,000 and $100,000 (that is, ≥ $90,000 and ≤ $100,000)
 select name
 from instructor
 where salary between 90000 and 100000;

-- 12. Find courses that ran in Fall 2017 or in Spring 2018
 (select course_id from section where semester = 'Fall' and year = 2017)
 union
 (select course_id from section where semester = 'Spring' and year = 2018);

-- 13. Find courses that ran in Fall 2017 and in Spring 2018
 (select course_id from section where semester = 'Fall' and year = 2017)
 intersect
 (select course_id from section where semester = 'Spring' and year = 2018);

-- 14. Find courses that ran in Fall 2017 but not in Spring 2018
 (select course_id from section where semester = 'Fall' and year = 2017)
 except
 (select course_id from section where semester = 'Spring' and year = 2018);
 
-- 15.  Find all instructors whose salary is null.
select name
from instructor
where salary is null;

-- 16. Find the average salary of instructors in the Computer Science department
select avg (salary) as avg_salary
from instructor
where dept_name= 'Comp.Sci.';

-- 17. Find the total number of instructors who teach a course in the Spring 2010 semester
select count(distinct ID)
from teaches
where semester = 'Spring' and year = 2018;

-- 18. Find the number of tuples in the course relation
select count(*)
from course;

-- 19.  Find the average salary of instructors in each department
select dept_name, avg (salary) as avg_salary
from instructor
group by dept_name;

-- 20. Find the names and average salaries of all departments whose average salary is greater than 42000
select dept_name, avg (salary) as avg_salary
from instructor
group by dept_name
having avg (salary) > 42000;

-- Total all salaries of instructors
select sum(salary)
from instructor;

-- 21. Find courses offered in Fall 2017 and in Spring 2018
select distinct course_id
from section
where semester = 'Fall' and year= 2017 and course_id in 
(select course_id
from section
where semester = 'Spring' and year= 2018);

-- 22.  Find courses offered in Fall 2017 but not in Spring 2018
select distinct course_id
from section
where semester = 'Fall' and year= 2017 and course_id  not in
(select course_id
from section
where semester = 'Spring' and year= 2018);

-- 23.  Find the total number of (distinct) studentswho have taken course sections taught by the instructor with ID 10101
select count(distinct ID)
from takes
where (course_id, sec_id, semester, year) in
(select course_id, sec_id, semester, year
from teaches
where teaches.ID= 10101);

-- 24. Find names of instructors with salary greater than that of some (at least one) instructor in the Biology department.
select name
from instructor
where salary > some (select salary
				 from instructor
				 where dept_name = 'Biology');

-- 25. Find the names of all instructors whose salary is greater than the salary of all instructors in the Biology department.
select name
from instructor
where salary > all (select salary
					from instructor
					where dept_name = 'Biology');

-- 26. Find all courses taught in both the Fall 2017 semester and in the Spring 2018 semester”
select course_id
from section as S
where semester = 'Fall' and year = 2017 and exists  
(select *
from section as T
where semester = 'Spring' and year= 2018 and S.course_id = T.course_id);

-- 27. Find all students who have taken all courses offered in the Biology department.
select distinct S.ID, S.name
from student as S
where not exists ( (select course_id
					from course
					where dept_name = 'Biology')
					except
					(select T.course_id
					from takes as T
					where S.ID = T.ID));

-- 28. Find all courses that were offered at most once in 2017
select T.course_id
from course as T
where unique (select R.course_id
			  from section as R
			  where T.course_id= R.course_id and R.year = 2017);

-- 29. Find the average instructors’ salaries of those departments where the average salary is greater than $42,000.”
select dept_name, avg_salary
from (
    select dept_name, avg(salary) as avg_salary
    from instructor
    group by dept_name
) as dept_avg
where avg_salary > 42000;

-- 30. Find all departments with the maximum budget 
with max_budget (value) as 
    (select max(budget)
     from department)
select department.dept_name
from department, max_budget
where department.budget = max_budget.value;


-- Modification:

-- Delete all tuples in the instructor relation for those instructors associated with a department located in the Watson building.
delete from instructor
where dept_name in (select dept_name
				from department
				where building = 'Watson');

-- Delete all instructors whose salary is less than the average salary of instructors
delete from instructor
where salary < (select avg (salary) from instructor);

-- Increase salaries of instructors whose salary is over $100,000 by 3%, and all others receive a 5% raise
update instructor
	set salary = salary * 1.03
	where salary > 100000;
update instructor
	set salary = salary * 1.05
	where salary <= 100000;


-- Chapter 4:

-- 1. A view of instructors without their salary
create view faculty as
	select ID, name, dept_name
	from instructor;
    
-- 2. Find all instructors in the Biology department
select name
from faculty
where dept_name = 'Biology';

-- 3. Create a view of department salary totals
create view departments_total_salary(dept_name, total_salary) as
	select dept_name, sum(salary)
	from instructor
	group by dept_name;
    

-- LAB exam:

-- 1.Find the names of all instructors, along with their department names and department building name.
select i.name, i.dept_name, d.building
from instructor as i, department as d
where i.dept_name = d.dept_name;

-- 2. Update the instructor relation where all instructors with salary over $100,000 receive a 3 percent raise, whereas all others receive a 5 percent raise.
update instructor
set salary = case
	when salary <= 100000 then salary * 1.05
	else salary * 1.03
	end;

select * from instructor;
    
-- 3.
delete from instructor
where salary is null and ID is not null;
select * from instructor;

-- 4.
select T.name
from instructor as T, instructor as S
where T.salary > S.salary and S.dept_name = 'Biology';

-- 5. For all instructors in the university who have taught some course, find their names and the course ID of all courses they taught by using natural join.
select name, course_id
from instructor natural join teaches;

-- 6. 
select name
from instructor
where dept_name = 'Physics'
order by name;

-- 7.
select dept_name, avg(salary) as avg_salary
from instructor
group by dept_name;

-- 1. To find the set of all courses taught in Fall 2009 and not in Spring 2010.
(select course_id from section where semester = 'Fall' and year = 2009)
except
(select course_id from section where semester = 'Spring' and year = 2010);

-- 2. Insert into instructors with a name "Jack" with salary who belongs to Chemistry department with ID 12343.
insert into department values ('Chemistry', 'Watson', 75000);
insert into instructor values ('12343', 'Jack', 'Chemistry', null );
select * from instructor;

-- 3.Insert a new course with the course_id MATH-161, title Coordinate Geometry, dept_name Math and credit is 3.
insert into department values ('Math', 'Watson', 73000);
insert into course values ('MATH-161', 'Coordinate Geomatry', 'Math', 3);
select * from course;

-- 4.Find the name of all instructors whose salary is less than at least one instructor in the Comp. Sci department.
select distinct T.name
from instructor as T, instructor as S
where T.salary < S.salary and S.dept_name = 'Comp. Sci';

-- 5.Find all instructors in the university who have taught some course, find their names of all courses they taught.
select name, course_id
from instructor natural join teaches;

-- 6.Find the titles of courses in the Computer Science department that have 4 credits.
select title
from course
where dept_name = 'Comp. Sci' and credits = 4;

-- 7.Find the name of all departments whose building name includes the substring 'Taylor'.
select dept_name
from department
where building like '%Taylor%';
