/*
1、什么是关联查询？
所谓的关联查询就是把多张表合在一起查询。数据来源于多张表。
又称为联合查询，或多表查询。

2、关联查询有一个前提条件：2个或多个表有关联字段。

3、n张表关联查询  必须找到或编写 n-1关联条件，否则会出现笛卡尔积现象。
  2个表关联查询 写 1个关联条件
  3个表关联查询 写 2个关联条件
  
  笛卡尔积现象：A表的n行记录 * B表的m行记录
*/

SELECT * FROM t_employee,t_department;

/*
4、以结果为导向，选择关联查询的方式。
关联查询的结果共7种：
（1）A∩B
（2）A
（3）A - A∩B
（4）B
（5）B - A∩B
（6）A∪B
（7）A∪B-A∩B
请结合excel表示例
*/

/*
关联查询：内连接
关键词：inner join
select 字段列表
from A表 inner join B表 on 关联条件
where 其他筛选条件;
*/
/*
#查询那些有部门的员工信息，已经他们对应的部门信息
*/

select e.*
FROM t_employee e INNER JOIN t_department d
ON e.did = d.did;

select eid,ename,salary,t_department.did,dname
from t_employee inner join t_department
on t_employee.did = t_department.did; 


/*
  关于内连接还有一种等价的写法：
  select 字段列表
  from A表 , B表
  where 关联条件 and 其他筛选条件;
*/
select eid,ename,salary,t_department.did,dname
from t_employee , t_department
where t_employee.did = t_department.did; 

/*
  A表 和 B表（假设定位A表为左表）
  
select 字段列表
from A表 left join B表 
on 关联条件
where 筛选条件;
*/
/*
#查询所有员工，包括那些没有部门的员工。如果有部门，查询对应的部门信息。

#结果：A
*/
SELECT * FROM t_employee LEFT JOIN t_department
ON t_employee.did = t_department.did;


/*
#基于员工表和部门表联合查询的情况下，查询所有员工，仅仅显示那些没有部门的员工
#结果：A-A∩B
*/
SELECT * FROM t_employee LEFT JOIN t_department
ON t_employee.did = t_department.did
WHERE t_employee.did is NOT NULL;
/*
#如果想要基于左连接，查询所有部门，包括没有员工的部门。如果有员工，显示部门对应的员工信息。
#结果：A，因为 此时A是t_department  A left join B
*/

SELECT * FROM t_department LEFT JOIN t_employee
ON t_department.did = t_employee.did;

/*#查询所有部门，包括没有员工的部门。如果有员工，显示部门对应的员工信息。
#结果：B， t_department是B表
*/

SELECT d.*,e.*
FROM t_employee e RIGHT JOIN t_department d
ON e.did = d.did;

/*#基于联合查询。查询所有部门，仅显示没有员工的部门*/
SELECT d.*,e.*
FROM t_employee e RIGHT JOIN t_department d
ON e.did = d.did
WHERE e.did IS NULL;