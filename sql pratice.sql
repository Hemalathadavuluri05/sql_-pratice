create database raviteja;
create table employee1(
employee_id varchar(50),
first_name varchar(21),
last_name varchar(62),
email varchar(40),
phone_number varchar(30),
hire_date varchar(15),
salary  int,
department_id varchar(30),
job_title varchar(70)
);
insert into employee1(employee_id,first_name,last_name,email,phone_number,hire_date,salary,
department_id,job_title)values 
('101','hari','teja','hariteja@gmail.com','3691248570','2/5/2001','500000','235','hr'),
('102','mani','kanta','manikanta@gmail.com','7852369410','5/6/2022','30000','245','senior manager'),
('103','naveen','kumar','naveenkumar@gmail.com','4563987210','6/9/2020','150000','365','manager'),
('104','hema','latha','hemalatha@gmail.com','9630215874','8/3/2025','250000','953','employee'),
('105','sravana','sandhya','sravanasandhya@gmail.com','2698713054','6/8/2024','1900000','698','employee'),
('106','rama','rao','ramarao@gmail.com','3759602148','3/9/2021','30000','956','it'),
('107','bala','krishna','balakrishna@gmail.com','3960218745','9/8/2022','450000','842','operation'),
('108','anuu','shetty','anuushetty@gmail.com','1632097458','7/6/2000','730000','498','it'),
('109','sai','venky','saivenky@gmail.com','1963205487','9/7/2023','80000','327','operation'),
('110','oom','kari',',oomkari@gmail.com','0936281547','9/4/2009','87000','972','hr');

select* from employee1;
# operators
# in operators
select* from employee1
where job_title IN('employee','hr');
#not in poerators
select* from employee1
where job_title  NOT IN('employee','hr');
#between  opreators
select* from employee1
where salary between 10000 and 35000;
# not between operators
select* from employee1
where salary  not between 10000 and 35000;
#like operators
select* from employee1
where first_name like's%';
#not like operators
select * from employee1
where last_name not like'%a';
#is operators
select* from employee1
where salary is null;
# is not operators
select * from employee1
where salary is not null;

SELECT MIN(salary) AS min_salary
FROM employee1;

SELECT MAX(salary) AS min_salary
FROM employee1;

select sum(salary),job_title
from employee1
group by job_title;

SELECT department_id, COUNT(*) AS manager_count
FROM employee1
WHERE job_title = 'manager'
GROUP BY department_id;

SELECT department_id, AVG(salary) AS avg_salary
FROM employee1
WHERE job_title IN ('clerk', 'analyst')
GROUP BY department_id;

select count(*),job_title
from employee1
where salary > 2369
group by job_title;
# having class and where class
SELECT MAX(salary) AS max_salary, department_id
FROM employee1
WHERE job_title = 'manager'
GROUP BY department_id
HAVING MAX(salary) > 5000;

select count(*),job_title
from employee1
group by job_title
having count(*)>2;


SELECT department_id, COUNT(*) AS employee_count
FROM employee1
WHERE job_title = 'it'
GROUP BY department_id
HAVING COUNT(*) > 2 AND COUNT(*) < 6;

# order by classes
select salary from employee1
order by salary DeSC ;

SELECT *
FROM employee1
ORDER BY salary DESC;








