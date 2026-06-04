CREATE DATABASE ch2;

USE ch2;

CREATE TABLE IF NOT EXISTS
t1(a TINYINT,b INT); -- tintint只能在[-128,127]

INSERT INTO t1 VALUES(3,56);

-- INSERT INTO t1 VALUES(165,56468); -- 报错

-- int(m)不会影响该类型的存储范围。影响的是当有zerofill要求时，不够m位，显示时用0凑够m位显示。
-- 如果没有zerofill也没有影响。
-- 如果用了zerofill，相当于就是加了unsigned。

START TRANSACTION;

USE ch2;

CREATE TABLE t2(
    i1 INT(8),
    i2 int(8) zerofill
);

INSERT INTO t2 VALUES(2,2);

SELECT * FROM t2;

COMMIT;

/*
python中的float其实是双精度浮点型，对应mysql的double类型。
python中的decimal.Decimal是定点型，对应mysql的decimal类型。
mysql中还有单精度浮点型float。
mysql中float：大约科学计数法小数点后7-8位
mysql中double：大约科学计数法小数点后15-16位
mysql中decimal：精度由自己定义，默认是0位
*/
USE ch2;
create table t4(a float, b double ,c decimal);
insert into t4 values(3.14159267895465, 3.14159267895465,3.14159267895465);
select * from t4;

-- 当float,double,decimal后面加了(m,d)，表示整数+小数的总位数不能超过m位，d表示小数点后是d位
-- 例如：(5,2)那么表示范围是-999.99 ~ 999.99
-- 这一点与整数类型不同，整数类型(m)不影响存储范围的，但是小数类型的(m,d)的m会影响存储范围。
create table t5(a float(5,2), b double(5,2) ,c decimal(5,2));
insert into t5 values(3.14159267895465, 3.14159267895465,3.14159267895465);
insert into t5 values(314.67895465, 314.67895465,314.67895465);
select * from t5;

/*
1、mysql中的字符串分为2大类：
（1）文本字符串
（2）二进制字符串（不讨论）
2、文本字符串中
（1）定长字符串char:
    char：只能存储1个字符
    char(m)：只能存储m个字符，无论你的值是否有m个字符，都会给你分配m个字符的位置
（2）变长字符串varchar
    varchar：错误，不能不写(m)
    varchar(m)：最多存储m个字符，但是如果值没有m个字符，会分配你实际值的宽度 + 1/2个字节
            1/2个字节是用与存储实际字符的数量
            
            例如：varchar(20)，实际值是“张三”，
              那么就会分配 张三实际需要的字节宽度 + 1个字节（1个字节中存储2这个数字）
  
  定长字符串：一般用于存储手机号码，身份证号码等定长信息，存取比较快。
  变长字符串：可以存储长度不确定的信息。可以节省内存等存储空间。
  
  char的(m)最多是255
  varchar的(m)最多是 65535/每一个字符的字节宽度，与编码方式有关
      ISO8859-1/Latin1:1个字符1个字节
      GBK:1个字符2个字节
      UTF-8（utf8mb4）:1个字符1-4个字节
      
    

*/


/*
  
（3）各种text：存储大段的文本。
（4）enum：枚举类型
    在备选值中任选1个。每一个候选值有1个数字，依次是1,2,3,4,5
    候选值最多可以是65535
（5）set：集合类型
    在备选值中任选n个。每一个候选值有1个数字，依次是1,2,4,8,16 
    候选值最多是64个
                
*/


/*
在mysql中的日期时间类型分为：
（1）year：年，只存年份值
（2）date：存储年-月-日
（3）time：存储时:分:秒
（4）datetime：存储年-月-日 时:分:秒，以文本方式存储
（5）timestamp：存储年-月-日 时:分:秒，以时间戳数字方式存储。timestamp会受时区影响。

每一种日期时间类型都有存储范围的限制。

mysql中的文本字符串，和日期时间值，需要加引号，一般是单引号。
双引号也可以，但是双引号更多是表示别名。
年份是一个整数值，可以不加单引号。
*/

create table t8(a year, b date, c time, d datetime, e TIMESTAMP);
-- insert into t8 values(2026, 2026-5-29, 12:00:00, 2026-5-29 12:00:00, 2026-5-29 12:00:00);#错误
insert into t8 values(2026, '2026-5-29', '12:00:00', '2026-5-29 12:00:00', '2026-5-29 12:00:00');
select * from t8;


set time_zone = '+8:00';

select * from t8;