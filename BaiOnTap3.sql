create database if not exists edu_db_b3;
use edu_db_b3;

create table teachers (
    teacher_id int auto_increment primary key,
    full_name varchar(100) not null
);

create table courses (
    course_id int auto_increment primary key,
    course_name varchar(100) not null,
    teacher_id int,
    tuition_fee decimal(10,2),
    foreign key (teacher_id) references teachers(teacher_id)
);

create table students (
    students_id int auto_increment primary key,
    full_name varchar(100) not null
);

create table enrollments (
    enrollment_id int auto_increment primary key,
    student_id int,
    course_id int,
    score decimal(5,2),
    foreign key (student_id) references students(students_id),
    foreign key (course_id) references courses(course_id)
);

insert into teachers (full_name) values
('Nguyen Van A'),
('Tran Thi B'),
('Le Van C'),
('Pham Van D');

insert into courses (course_name,teacher_id,tuition_fee) values
('Lập trình Web',1,3000000),
('Cơ sở dữ liệu',1,2500000),
('Java',2,2800000),
('Python',null,3500000),
('System Design',3,4000000);

insert into students (full_name) values
('Student 1'),
('Student 2'),
('Student 3'),
('Student 4'),
('Student 5'),
('Student 6');

insert into enrollments (student_id,course_id,score) values
(1,1,8.0),
(1,2,7.0),
(1,3,4.0),
(2,1,9.0),
(2,2,6.0),
(2,3,5.5),
(3,1,3.0),
(3,2,4.0),
(4,3,8.0),
(5,3,4.5),
(6,1,7.0),
(6,2,8.0),
(6,3,6.5);

select 
    t.teacher_id,
    t.full_name,
    count(c.course_id) as total_courses
from teachers t
left join courses c on t.teacher_id = c.teacher_id
group by t.teacher_id, t.full_name;

select 
    c.course_id,
    c.course_name,
    count(e.student_id) * c.tuition_fee as total_revenue
from courses c
left join enrollments e on c.course_id = e.course_id
group by c.course_id, c.course_name, c.tuition_fee;

select 
    s.students_id,
    s.full_name,
    count(e.course_id) as total_courses
from students s
join enrollments e on s.students_id = e.student_id
group by s.students_id, s.full_name
having count(e.course_id) >= 3;

select 
    c.course_id,
    c.course_name,
    avg(e.score) as avg_score
from courses c
join enrollments e on c.course_id = e.course_id
group by c.course_id, c.course_name
having avg(e.score) < 5.0;