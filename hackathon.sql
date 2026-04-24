create database hackathon;
use hackathon;

create table Department (
	department_id varchar(10) primary key,
    department_name varchar(100) unique,
    location varchar(255)
);

create table Employee (
	employee_id varchar(10) primary key,
    full_name varchar(100),
    email varchar(100) unique,
    phone_number varchar(150) unique,
    hire_date date,
    department_id varchar(10) 	
);

create table Project (
	project_id int primary key auto_increment,
    project_name varchar(150),
    budget decimal(10,2),
    status varchar(50)
);

create table  Assignment (
	 assignment_id int primary key 	auto_increment,
     employee_id varchar(10),
     project_id int,
     role varchar(50),
     bonus_amout decimal(10,2)
);

insert into Department (department_id, department_name , location)
value ('D001', 'Information Technology','Floor 4, Building A'),
	  ('D002', 'Human Resources','Floor 2, Building B'),
      ('D003', 'Finance & Accounting','Floor 3, Building A'),
      ('D004','Marketing & Sales','Floor 5, Building C'),
      ('D005', 'Research & Development','Floor 6, Building D');
      
 insert into Employee (employee_id, full_name,email,phone_number,hire_date,department_id)
 values ('E001', 'Nguyen Minh Anh', 'anh.nm@company.com' , 0912345678 , 2022-01-15 , 'D001'),
		('E002','Tran Thi Thanh','thanh.tt@company.com', 0923456789, 2021-05-20 ,'D002'),
        ('E003','Pham Hoang Nam','nam.ph@company.com', 0934567890 , 2023-03-10 ,'D001'),
        ('E004', 'Le Thu Thao' , 'hao.lt@company.com' , 0945678901 , 2020-11-25 ,'D003'),
        ('E005' , 'Vu Duc Cuong' , 'cuong.vd@company.com' , 0956789012 , 2024-02-01 , 'D005');
        
insert into Project (project_id , project_name , budget , status )
value ( 1 , 'ERP System Upgrade' , 500000.00 , 'Active'),
      ( 2 , 'Mobile App Launch' ,250000.00,  'Pending'),
      ( 3 , 'Annual Financial Audit ' ,100000.00 , 'Completed'),
      ( 4 ,  'Market Expansion Asia' , 800000.00, 'Active'),
      ( 5 , 'AI Research Pilot' , 150000.00 , 'Pending' );

insert into Assignment (assignment_id, employee_id, project_id, role, bonus_amount )
value ( 1 , 'E001', 1 , 'Manager', 2000.00 ),
      ( 2 , 'E003' , 1 , 'Developer', 1700.00),
      ( 3 , 'E003' , 4 , 'Developer' , 1500.00), 
      ( 4 , 'E004' , 3 , 'Tester' , 1300.00),
      ( 5 , 'E001' , 5 , 'Tester' , 1000.00);

update Department
set loction = 'Landmark Tower, HCM City'
where department_id = 'D003';

update Project
set budget = budget * 1.20,
	status = 'active'
where project_id = 1;

delete from assignment
where bonus_amount < 1200
and project_id in (
select project_id from project where status 'Completed'
);

select project_id , project_name
from project
where budget > 300000 and status = 'active';

select full_name , email , phone_number
from employee
where full_name like '%Anh%';

select employee_id , full_name, hire_date
from employee
order by hire_date desc;

select employee_id, full_name,hire_date
from employee
order by hire_date asc
limit 3;

select employee_id, full_name
from employee
limit 2 offset 2;

