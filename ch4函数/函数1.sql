/*
系统预定义的函数分为：
1、单行函数：原来查询的结果有n行，经过函数的计算结果仍然是n行。
2、多行函数/分组函数/聚合函数
    加了group by 分组，有几个组，结果有几行
    没有加group by 分组，总共一行记录
*/
-- 单行函数的演示

USE testbase;

SELECT e.ename,year(e.birthday) FROM t_employee e;

-- 多行函数,聚合函数，分组函数演示
SELECT SUM(e.salary)/count(eid)
FROM t_employee e;

SELECT did,SUM(e.salary)/count(eid)
FROM t_employee e
WHERE did is NOT NULL
GROUP BY e.did;

/*
常见的几个聚合函数：
（1）平均值：avg(字段) 或 avg(表达式)
（2）最大值：max(字段) 或 max(表达式)
（3）最小值：min(字段) 或 min(表达式)
（4）总和：sum(字段) 或 sum(表达式)
（5）计数：count(字段) 或 count(表达式)

以上函数可以与group by 结合使用，后面再讲。
*/

SELECT avg(e.salary) AS `平均工资`,
MAX(e.salary) AS `最高工资`,
MIN(e.salary) AS `最低工资`,
SUM(e,salary) as `薪资总和`
FROM t_employee e;

SELECT AVG(e.salary * (1+ifnull(e.commission_pct,0))),
     MAX(e.salary * (1+ ifnull(e.commission_pct,0)))
FROM t_employee e;
/*
数学函数
*/
select ceil(2.2821452),floor(2.2821452),
    round(2.2861452, 2),truncate(2.2861452, 2);
    
-- 查询公司的平均薪资，保留小数点后2位
select round(avg(salary),2) as 平均薪资 from t_employee;

select format(8631453215.864532152,2); -- 如果整数部分比较长，会三位一组用逗号分割