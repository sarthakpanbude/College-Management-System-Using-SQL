create database college_management;
use college_management;
create table student(
student_id int primary key,
name varchar(50),
dob date,
state varchar(50),
admission_year int
);
create table course(
course_id int primary key auto_increment,
course_name char(255),
credits int
);
create table enrollment(
enroll_id int primary key auto_increment,
student_id int,
course_id int,
marks int,
    foreign key(student_id) references student(student_id),
	foreign key(course_id) references course(course_id)
);
insert into student(student_id,name,dob,state,admission_year)
values(1, 'Priya Verma', '2003-11-25', 'Gujarat', 2020),
(2, 'Rohan Desai', '2005-06-18', 'Karnataka', 2022),
(3, 'Sneha Patil', '2004-09-05', 'Madhya Pradesh', 2021),
(4, 'Vikram Singh', '2003-01-29', 'Rajasthan', 2020),
(5, 'Anjali Nair', '2005-07-14', 'Kerala', 2022),
(6, 'Sarthak Joshi', '2004-12-09', 'Maharashtra', 2021),
(7, 'Meera Kulkarni', '2003-05-30', 'Telangana', 2020),
(8, 'Arjun Mehta', '2005-08-21', 'Delhi', 2022),
(9, 'Kavita Rao', '2004-04-11', 'Haryana', 2021),
(10, 'Mahesh Kale', '2007-01-08', 'Maharashtra', 2024);
insert into course(course_name,credits)
values('Computer Science Basics', 4),
('Database Management Systems', 3),
('Operating Systems', 4),
('Data Structures', 3),
('Python Programming', 4),
('Web Development', 3),
('Machine Learning Intro', 4),
('Computer Networks', 3),
('Software Engineering', 3),
('Cloud Computing Fundamentals', 4);
insert into enrollment(student_id,course_id,marks)
values(1, 1, 85),
(1, 2, 78),
(2, 3, 90),
(2, 4, 72),
(3, 5, 88),
(3, 6, 67),
(4, 7, 81),
(4, 8, 74),
(5, 9, 92),
(5, 10, 69),
(6, 1, 76),
(6, 3, 84),
(7, 2, 91),
(7, 4, 63),
(8, 5, 87),
(8, 7, 71),
(9, 6, 89),
(9, 8, 77),
(10, 9, 95),
(10, 10, 66);

select*from student;
select*from course;
select*from enrollment;

#1. Select students from a state

SELECT * FROM student
WHERE state = 'Maharashtra';

#2. Sort by marks

select student_id, name, marks
from student
join enrollment using (student_id)
order by marks desc;

#3. Top 10 students

select student_id, name, marks
from student
join enrollment using(student_id)
order by marks desc
limit 10;

#4. Count students per course

SELECT course_id, COUNT(student_id)
FROM enrollment
GROUP BY course_id;

# 5. Average marks per course

SELECT course_id, AVG(marks) AS average_marks
FROM enrollment
GROUP BY course_id;

# 6. Pagination with limit/offset

SELECT * FROM student
LIMIT 0, 5;   -- Page 1
SELECT * FROM student
LIMIT 5, 5;   -- Page 2
SELECT * FROM student
LIMIT 10, 5;  -- Page 3

#7. Joins: student → enrollment → course

SELECT 
    s.student_id,
    s.name,
    c.course_name,
    e.marks
FROM student s
JOIN enrollment e ON s.student_id = e.student_id
JOIN course c ON e.course_id = c.course_id;


#8. Create views for easy reporting.

	# 1. View: Complete student details with course & marks
	CREATE or replace VIEW student_course_report AS
	SELECT 
		s.student_id,
		s.name,
		s.state,
		s.admission_year,
		c.course_name,
		e.marks
	FROM student s
	JOIN enrollment e ON s.student_id = e.student_id
	JOIN course c ON e.course_id = c.course_id;

	# 2. View: Average marks per course

	CREATE or replace VIEW avg_marks_per_course AS
	SELECT 
		c.course_id,
		c.course_name,
		AVG(e.marks) AS average_marks
	FROM course c
	JOIN enrollment e ON c.course_id = e.course_id
	GROUP BY c.course_id, c.course_name;

	#3. View: Count of students per course

	CREATE or replace VIEW student_count_per_course AS
	SELECT 
		c.course_id,
		c.course_name,
		COUNT(e.student_id) AS total_students
	FROM course c
	LEFT JOIN enrollment e ON c.course_id = e.course_id
	GROUP BY c.course_id, c.course_name;

	#4. View: Top students (marks descending)

	CREATE or replace VIEW top_students AS
	SELECT 
		s.student_id,
		s.name,
		c.course_name,
		e.marks
	FROM student s
	JOIN enrollment e ON s.student_id = e.student_id
	JOIN course c ON e.course_id = c.course_id
	ORDER BY e.marks DESC;
    
#9. Analyze which course has highest average marks

SELECT course_id, AVG(marks) AS avg_marks
FROM enrollment
GROUP BY course_id
ORDER BY avg_marks DESC
LIMIT 1;


