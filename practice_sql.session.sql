-- 部门表
CREATE TABLE dept(
    dept_id INT PRIMARY KEY AUTO_INCREMENT,
    dept_name VARCHAR(20) NOT NULL COMMENT '部门名称',
    loc VARCHAR(20) COMMENT '部门地点'
);

-- 员工表
CREATE TABLE emp(
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_name VARCHAR(20) NOT NULL COMMENT '员工姓名',
    job VARCHAR(20) COMMENT '岗位',
    salary DECIMAL(8,2) COMMENT '薪资',
    hire_date DATE COMMENT '入职日期',
    dept_id INT COMMENT '所属部门编号'
);

-- 插入测试数据
INSERT INTO dept(dept_name,loc) VALUES
('研发部','北京'),('市场部','上海'),('财务部','广州');

INSERT INTO emp(emp_name,job,salary,hire_date,dept_id) VALUES
('张三','开发',8500,'2021-03-15',1),
('李四','测试',7200,'2022-05-20',1),
('王五','销售',6800,'2020-11-08',2),
('赵六','销售',9100,'2021-09-12',2),
('孙七','会计',7800,'2022-01-25',3),
('周八','人事',6200,'2023-02-10',NULL);

SELECT u.emp_name,u.job,u.salary
FROM emp u
ORDER BY u.salary DESC;

SELECT COUNT(e.emp_id),AVG(e.salary),MAX(e.salary)
FROM emp e
GROUP BY e.dept_id
HAVING AVG(salary)>7500;

INSERT INTO emp e VALUES(('吴九','开发',8300,'2024-01-01',1));

UPDATE emp  SET salary = salary + 500
WHERE job = '销售';

DELETE FROM emp WHERE dept_id IS NULL;

SELECT emp_name,job,salary
FROM emp
WHERE  emp_name = '赵%' and job = '开发';

SELECT e.emp_name,e.job,e.salary
FROM dept de LEFT JOIN emp e
ON de.dept_id = e.dept_id
WHERE de.loc in ('北京','上海');
