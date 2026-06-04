/*
字符串函数
*/
USE testbase;
select concat(ename, ':', tel) from t_employee;
select concat_ws(':', ename,  tel) from t_employee;

-- length(字符串)：占的字节数量
-- char_length(字符串)：字符数量
SELECT e.ename,char_length(e.ename)
FROM t_employee e;
-- 返回'e'在'hello'中的位置。python等编程语言中，索引是从0开始，mysql中是1开始的。

SELECT locate('e','hello');

-- 返回员工最左边的字
SELECT concat(LEFT(e.ename,1),'**')
FROM t_employee e;

-- owo，从hello的第5个字符开始截取3个字符
select substring("helloworld", 5, 3);

select substring_index("hello,world,python,atguigu,chai", ",", -3);
-- 从右边开始数，截取第3个,右边的所有字符 python,atguigu,chai

/*
日期时间函数
*/
-- 获取系统日期、时间
SELECT curdate(),curtime(),now();
-- 查询员工年龄
SELECT e.ename, e.birthday,YEAR(curdate())- YEAR(e.birthday)
FROM t_employee e;

SELECT e.ename FROM t_employee e
WHERE MONTH(e.birthday) = month(curdate());
/*
EXTRACT：从日期/时间中截取某个部分（年、月、日、时、分、秒等）。

DATEDIFF：计算两个日期之间相差的天数（结果是个整数）。
*/
-- 提取今天的年月
select extract(YEAR_MONTH FROM curdate());

select ename as 姓名,birthday as 出生日期, 
      datediff(curdate(),birthday) as 间隔天数
from t_employee;


/*
加密函数
*/
drop table `t_user`;
CREATE TABLE `t_user`(
  `id` INT,
  `username` VARCHAR(20),
  `password` VARCHAR(500)
);

insert into t_user values(1,'chai','123456');
insert into t_user values(2,'chai', md5('123456'));
insert into t_user values(3,'chai', sha('123456'));
insert into t_user values(3,'chai', sha2('123456',0));

-- 这里是为了演示不同的加密函数的结果不同，实际开发中，不可能在同一个表中对同一个字段采用不同的加密规则。

select * from t_user where username='chai' and password='123456';
select * from t_user where username='chai' and password=md5('123456');


/*
条件判断函数
*/
/*
查询员工的姓名，入职日期，
如果入职日期超过10年，显示老员工，不到10年，显示新员工
*/
SELECT e.ename,e.hiredate,
if(YEAR(curDate()) - YEAR(hiredate) > 10 || 
(YEAR(curDate()) - YEAR(hiredate) > 10 && MONTH(curdate()) > month(hiredate)),
'老员工','新员工')
FROM t_employee e;

/*
#查询员工的薪资
#如果薪资超过20000，显示高薪
#如果薪资15000-20000，显示正常薪资
#如果薪资10000-15000，显示较低薪资
#如果薪资10000以下，显示太低薪资
*/
SELECT ename,salary,
case WHEN salary>20000 THEN '高薪'
    when salary<=20000 AND salary>15000 then '正常薪资'
    when salary<=15000 AND salary>10000 THEN '较低薪资'
    else '太低薪资'
end
FROM t_employee;
/*
#查询工作地点
#把,去掉，看少了几个字符
#原来字符的长度 - 把,去掉字符的 长度
*/

SELECT work_place,
char_length(work_place) - char_length(REPLACE(work_place,',',''))
FROM t_employee e;