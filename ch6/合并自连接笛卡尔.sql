/*
按照SQL的标准，关联查询还有一种叫做 全外连接的情况。
外连接分为：left outer join ,right outer join ,full outer join
但是MySQL中不支持full outer join。

  左外连接：A表 left outer join B表 得到的是A 或 A-A∩B
  右外连接：A表 right outer join B表 得到的是B 或 B-A∩B
  全外连接：A表 full outer join B表 得到的是A∪B 或 A∪B-A∩B（MySQL没有这种直接写法，需要用其他写法代替）
  
MySQL使用union合并2个查询语句的结果，从而实现A∪B 或 A∪B-A∩B
#如果合并结果的2个select语句的展示的列数对不上，是不能合并的
*/

/*
#查询所有员工，所有部门，包括没有部门的员工，包括没有员工的部门。
#结果：A∪B*/

SELECT e.*,d.*
FROM t_employee e LEFT JOIN t_department d
ON e.did = d.did

UNION -- 自动去重

SELECT e.*,d.*
FROM t_employee e LEFT JOIN t_department d
ON e.did = d.did;



SELECT e.*,d.*
FROM t_employee e LEFT JOIN t_department d
ON e.did = d.did

UNION ALL-- 不去重

SELECT e.*,d.*
FROM t_employee e LEFT JOIN t_department d
ON e.did = d.did;

/*
#查询所有员工，所有部门，仅仅显示没有部门的员工和没有员工的部门。
#结果：A∪B - A∩B  等价于 A-A∩B  + B-A∩B*/

SELECT * FROM t_employee e LEFT JOIN t_department d
ON e.did = d.did
WHERE e.did IS NULL

UNION

SELECT * FROM t_department d LEFT JOIN t_employee e
ON d.did = e.did
WHERE e.did is null;


/*
关联关系的2个表是有主次之分的。
主表/父表：关联字段一定不会为NULL
从表/子表；关联字段可能为NULL

在关联查询的时候，统一写从表/子表.关联字段 is null 是OK的。

员工表和部门表：
主表/父表：部门表
从表/子表：员工表
这2个表是通过部门编号（它是部门信息的一部分）进行关联的。部门的信息主要在部门表中。
       员工表中的部门编号只是员工信息中一个次要字段。在员工表中员工编号，姓名才是主要字段。
       
   或者从另外一个角度来说，员工表的部门编号的取值，受 部门表的部门编号取值的限制。
      员工能选择什么部门，一定是部门表中有对应的记录才能选择。

*/



/*
1、什么是自连接？
所谓自连接就是指 A表 与 A表 自己联合查询。但是也依然要在A表中找到2个字段的关联关系。

2、如何实现自连接呢？
此时就需要通过“虚拟化”来实现，其实本质就是给A表分别取不同的别名，
通过别名实现1张表变成2张表。

*/


/*#查询所有员工的编号，姓名，以及他直属领导的编号，姓名*/

SELECT e1.eid,e1.ename,e2.eid,e2.ename
FROM t_employee e1 LEFT JOIN t_employee e2
ON e1.mid = e2.eid;


/*
注意：

- 两个表left join或right join不紧跟on关联条件直接报错。
- 都是inner join的话，关联条件可以写到on中，也可以写到where中，但是建议用on，可读性更好，where用于编写其他筛选条件。
- n表关联查询一定要有n-1个关联条件
- 两个表inner join不紧跟关联条件，或者关联条件数量不对，会产生笛卡尔积。

*/

/*
n张表关联查询  必须找到或编写 n-1关联条件，否则会出现笛卡尔积现象。
  2个表关联查询 写 1个关联条件
  3个表关联查询 写 2个关联条件
  4个表关联查询 写 3个关联条件
  ...
*/

/*#需要：查询每一个员工的编号，姓名，薪资，他对应的部门编号，部门名称，职位编号，职位名称*/

