CREATE DATABASE onlinecourse;

USE onlinecourse;


Create table admin(
 admin_name varchar(50),
 admin_password varchar(50)
 );
Create table student(
 student_id int primary key AUTO_INCREMENT , 
 student_name varchar(50),
 student_password varchar(50)
 );
Create table course(
 course_id int primary key  AUTO_INCREMEN, 
 course_name varchar(50),
 description varchar(50)
 );
Create table enrolment(
     enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
     student_id INT NOT NULL,
     course_id INT NOT NULL,
     FOREIGN KEY (student_id) REFERENCES Student(student_id),
     FOREIGN KEY (course_id) REFERENCES Course(course_id),
     UNIQUE(student_id, course_id)
 );
 insert into admin(admin_name,admin_password)
  values('admin','admin'); 