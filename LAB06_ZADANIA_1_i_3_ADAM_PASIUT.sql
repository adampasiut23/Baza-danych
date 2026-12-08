###zadanie 1
select AVG(pensja) as srednia_pensja
from EMPLOYEE;

select AVG(pensja) as srednia_pensja, count(EMPLOYEE_NAME) as liczba_pracownikow
from EMPLOYEE
group by JOB_POSITION_ID;

select avg(year(current_date()) - year(BIRTH_DATE)) as sredni_wiek, DEPARTMENT_ID 
from EMPLOYEE
group by DEPARTMENT_ID;

###zadanie 2 
select sum(pensja) as laczna_pensja, DEPARTMENT_ID 
from EMPLOYEE
group by DEPARTMENT_ID  
order by laczna_pensja desc;

select avg(pensja) as srednia_pensja, JOB_POSITION_ID 
from EMPLOYEE 
group by JOB_POSITION_ID
having count(EMPLOYEE_NAME) >= 3 and srednia_pensja > 3000;

select count(distinct pensja), DEPARTMENT_ID 
from EMPLOYEE
group by DEPARTMENT_ID
having count(EMPLOYEE_NAME) > 4
order by count(distinct pensja) desc;

###zadanie 3
create table JOB_POSITION as select * FROM company_2025.JOB_POSITION;

SELECT COUNT(EMPLOYEE.EMPLOYEE_NAME), DEPARTMENT.DEPARTMENT_NAME
FROM EMPLOYEE
RIGHT JOIN DEPARTMENT
ON EMPLOYEE.DEPARTMENT_ID = DEPARTMENT.DEPARTMENT_ID
group by DEPARTMENT.DEPARTMENT_NAME;

-- lacznie imie i nazwisko
SELECT CONCAT(EMPLOYEE.FIRST_NAME,' ', EMPLOYEE.LAST_NAME) as full_name, DEPARTMENT.DEPARTMENT_NAME
FROM EMPLOYEE
RIGHT JOIN DEPARTMENT
ON EMPLOYEE.DEPARTMENT_ID = DEPARTMENT.DEPARTMENT_ID;

-- concat dla grupy
SELECT 
	group_concat(
		CONCAT(EMPLOYEE.FIRST_NAME,' ', EMPLOYEE.LAST_NAME) 
		SEPARATOR ', '
    ) as wszyscy_pracownicy,
    DEPARTMENT.DEPARTMENT_NAME
FROM EMPLOYEE
RIGHT JOIN DEPARTMENT
ON EMPLOYEE.DEPARTMENT_ID = DEPARTMENT.DEPARTMENT_ID
GROUP BY DEPARTMENT.DEPARTMENT_NAME;