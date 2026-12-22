create database Instagram;
-- drop database Instagram;
use Instagram;

show databases;
show tables;
create table users(
user_id int primary key auto_increment,
username varchar (15) unique not null,
fullname varchar(25) not null,
email varchar(50) not null,
password varchar(20) not null,
isverified boolean default False,
createdat datetime default current_timestamp,
check(length(password)>=8)
);
alter table users rename to user_info;

alter table users modify fullname varchar(50);
alter table users change column username user_name varchar(30) unique not null;
alter table users add column phone_number char(10);
alter table users drop column phone_number;

describe user_info;
insert into user_info(user_name, fullname, email, password) value
("srihari","Srihari","srihari@gmail.com","12345678");

insert into user_info(user_name, fullname, email, password) values
("bhargav","Bhargav","bhargav@gmail.com","54783937"),
("nikhil","nikhil","nikhil@gmail.com","42167975"),
("lokesh","lokesh","lokesh@gmail.com","86736567");

insert into user_info values
(5,"yaswanth","yaswanth","yaswanth@gmail.com","62548328",True,"2026-12-16 11:40:10"),
(6,"dinesh","dinesh","dinesh@gmail.com","43526532",True,"2026-12-16 11:41:10"),
(7,"gowtham","gowtham","gowtham@gmail.com","253678983",True,"2026-12-16 11:42:10");

select * from user_info;

update user_info 
set email = "nikhil07@gmail.com"
where user_id = 4;

update user_info
set isverified = True
where user_id = 5;

update user_info
set isverified = True;

-- for this safe updated error,
select @@sql_safe_updates;   -- check the status, if it is 1 set it to 0 to modify the bulk data in the table
set @@sql_safe_updates = 0;


select * from user_info;

delete from user_info where user_id=8;
delete from user_info where user_name = "srihari";
delete from user_info where isverified = True;



create table posts(
post_id int primary key,
user_id int not null,
caption text,
imageurl varchar(255) not null,
likescount int default 0,
createdat timestamp default current_timestamp,
foreign key(user_id) references user_info(user_id)
);
desc posts;

create table comments(
comment_id int primary key,
post_id int not null,
user_id int not null,
commenttext varchar(255) not null,
createdat datetime default current_timestamp,
foreign key(user_id) references user_info(user_id),
foreign key(post_id) references posts(post_id)
);


create table likes(
like_id int primary key,
user_id int not null,
post_id int not null,
likedat datetime default current_timestamp,
foreign key(user_id) references user_info(user_id),
foreign key(post_id) references posts(post_id)
);



