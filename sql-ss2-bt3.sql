use CompanyDB;

create table Departments(
id Int,
Name varchar(50)
);
-- gắn khóa chính của Departments
alter table Departments
add Primary key(id); 

ALTER TABLE Employees 
CHANGE Department DepartmentID Int;
-- gắn khóa chính của Departments thành khóa ngoại cho bẳng Employees
ALTER TABLE Employees 
ADD CONSTRAINT FK_
FOREIGN KEY (DepartmentID) REFERENCES Departments (id);

insert into Departments (id, Name)
            Values (1, 'DEV'),
            (2, 'Phòng nhân sự');
            
insert into Employees(FirstName, LastName, HireDate, Salary, DepartmentID)
            Values ('Nguyễn Văn', 'B', '2025-12-12', 60000000, 1);

select * from Employees where DepartmentID = 1;
-- Tắt cập nhật an toàn 
SET sql_safe_updates=0;

update Employees set Salary = 4000000 where LastName = 'A';

delete from Employees where Salary < 5000000;

