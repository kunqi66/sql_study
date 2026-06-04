USE testbase;
/*
区间判断：between x and y
       not between x and y
集合判断：x in (集合元素)
      not x in (集合元素)
模糊查询：like '_或%内容'  _一个下划线代表1个字符，%代表任意个字符
*/

SELECT * FROM t_employee WHERE salary BETWEEN 10000 AND 15000;

SELECT * FROM t_employee WHERE salary NOT BETWEEN 10000 AND 15000;

SELECT * FROM t_employee WHERE ename IN ('韩庚年','刘烨','贾宝玉');

SELECT * FROM t_employee WHERE ename LIKE '%冰%';

/*
逻辑与：&& 或 and
逻辑或：|| 或 or
逻辑非：! 或 not
逻辑异或： xor
*/
-- 查询薪资高于15000 或 奖金比例不为NULL的员工信息，但是不能两个同时满足，也不能两个同时不满足。
select * from t_employee where salary > 15000 xor  commission_pct is not null;

/*
#（1）判断时
xx is null
xx is not null
xx <=> null

#(2)计算时
ifnull(xx,代替值)  当xx是null时，用代替值计算
*/

