/*
加：+
	在MySQL +就是求和，没有字符串拼接
减：-
乘：*
除：/   div（只保留整数部分）
	div：两个数相除只保留整数部分 等价于python中的 //
	/：数学中的除
模：%   mod

mysql中没有 +=、-=等、++、--等运算符
*/

select 4 + 8;
-- select 'hello' + 'world'; #无法实现拼接
select CONCAT('hello','world');
select CONCAT_WS('-','hello','world');

select 9 / 5;
select 9 div 5;
select 9 % 5 , 9 mod 5;

/*
比较运算符：
大于：>
小于：<
大于等于：>=
小于等于：>=
等于：=   不能用于null判断。MySQL没有==写法。
不等于：!=  或 <>  不能用于null判断

安全等于：<=> 可以用于null判断
*/
use testbase;

SELECT * FROM t_employee WHERE salary > 20000;

SELECT * FROM t_employee WHERE ename = '贾宝玉';

SELECT * FROM t_employee WHERE did != 1;
select * FROM t_employee WHERE did <> 1;

SELECT * FROM t_employee WHERE commission_pct IS NOT NULL;

SELECT * FROM t_employee WHERE commission_pct<=>NULL;

SELECT * FROM t_employee WHERE commission_pct is NULL;
