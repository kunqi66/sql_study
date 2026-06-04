USE testbase;
/*
添加语句的形式：
（1）一次添加一条记录，然后为所有字段赋值。
*/
insert into t_department values(7,'安保部', '负责安全工作');
/*
（2）一次添加一条记录，然后为部分字段赋值。未赋值的字段是默认值。
*/
insert into t_department(did,dname) values(8,'运营部');

/*
（3）一次添加多条记录，每一条记录为所有字段赋值。
*/
insert into t_department values
(9,'测试1', '测试简介1'),
(10,'测试2', '测试简介2'),
(11,'测试3', '测试简介3');

/*
（4）一次添加多条记录，每一条记录为部分字段赋值。
*/
insert into t_department(did,dname) values
(12,'运营部1'),
(13,'运营部2'),
(14,'运营部3');


/*
修改语句
（1）修改部分行的部分字段
update 表名称 set 字段名1 = 新值,字段名2 = 新值
where 条件;

*/

update t_department set description = '负责营销工作'
where dname = '运营部';
/*
#修改所有1号部门的员工的薪资比原来多100元，
#如果奖金比例commission_pct不为null，保留不变，
#如果奖金比例commission_pct为null，设置为0.1
*/

UPDATE t_employee SET salary = salary + 100;

UPDATE t_employee SET commission_pct = if(commission_pct IS NULL,0.1,commission_pct);

/*
（2）修改所有行的某些字段值
update 表名称 set 字段名1 = 新值,字段名2 = 新值;
*/
update t_employee set salary = salary + salary*0.1,commission_pct = 0.25;

/*
删除语句
（1）删除部分行
*/

delete from t_department where did in (12,13,14);


/*
（2）删除所有行，但是表结构还在。 相当于清空表。
*/
delete from t_department;



/*
（3）删除所有行的数据，表结构是重建。相当于截断表。
*/
truncate t2;

DROP TABLE t2;

DROP DATABASE ch2;

/*
delete from 表名称; 与  truncate 表名称; 的区别？
delete from 表名称; 逐行删除（效率较低）。如果手动提交事务的情况下，提交之前可以回滚。
truncate 表名称; 把表drop掉，重建一张新的（效率高）。是无法回滚的。
注意区分：删除表  drop table 表名称;  数据和表结构都没有了。
*/

