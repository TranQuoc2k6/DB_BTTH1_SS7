create database btth1_ss7;
use btth1_ss7;

create table departments (
	dept_id int primary key auto_increment,
    dept_name varchar(100) not null,
    rating varchar(100)
);

insert into departments (dept_name, rating) 
values
	('sales', 'excellent'),
    ('hr', 'good');

create table employees (
	emp_id int primary key,
    emp_name varchar(100) not null,
    phone char(10) unicode,
    kpi_score int,
    dept_id int, 
    foreign key (dept_id) references departments(dept_id)
);

insert into employees
values
	(101, 'Nguyễn Văn Tuấn', '0901112233', 85, 1),
	(102, 'Trần Mai Phương', '0912223344', 92, 1),
	(103, 'Lê Hoàng Phúc', '0923334455', 75, 2),
	(104, 'Phạm Hải Yến', '0934445566', 88, 2);

select emp_name, kpi_score
from employees
where kpi_score > (
	select avg(kpi_score)
    from employees
);

select *
from employees
where dept_id in (
	select dept_id
    from departments
    where rating = 'excellent'
);

from (select emp_name, phone from employees) as employee_contacts
