/*
--------------------------------------------------
Course       : MySQL Practical
Session      : College Training and Placement Management
Topic        : Database Management
Purpose      : Managing Student Training and Placement Records
Author       : Sreelakshmi Jayachandran
Date         : 14-12-2026
--------------------------------------------------
*/
create database placement_db;
use placement_db;

create table Students (
StudentId int primary key,
StudentName varchar (50),
Gender varchar(10),
Department varchar(50),
Semester int,
CGPA decimal (3,2),
City varchar(50)
);

create table TrainingPrograms (
ProgramId int primary key,
ProgramName varchar(50),
Trainer varchar(50),
Fee decimal(10,2),
Duration int
);

create table Registration (
RegistrationID int primary key,
StudentId int,
ProgramId int,
RegistrationDate Date,
Status varchar(50),
Score int,
foreign key (StudentId) references Students(StudentId),
foreign key (ProgramId) references TrainingPrograms(ProgramId)
);

create table ScholarshipStudents (
StudentId int primary key,
StudentName varchar(50),
Department varchar(50),
CGPA decimal (3,2)
);