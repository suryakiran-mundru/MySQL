create database Instagram;
-- drop database Instagram;
use Instagram;
/* this is a 
multiline comment*/

show databases;

/*create table tablename(
colname datatype constraint,
colname datatype constraint,
colname datatype constraint); */

/*
Data types

1. int bigint decimal(10,2), float double tinyint boolean -> numerical
2. char varchar text enum -> character
3. date time datetime timestamp -> date and time

*/

/* 
Constraints

Primary key ->
foreign key -> add a relation between tables
unique      -> No repetition , no duplicates
not null    -> should not be empty
default     -> Automatically assigns a predefined value when the user does not provide a value for that column.
check       -> Ensures that inserted or updated values satisfy a specified condition

*/

/*
alter table add column
modify
change
delete column(drop)
rename
*/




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
show tables;
describe users;

create table posts(
post_id int primary key,
user_id int not null,
caption text,
imageurl varchar(255) not null,
likescount int default 0,
createdat timestamp default current_timestamp,
foreign key(user_id) references users(user_id)
);
desc posts;

create table comments(
comment_id int primary key,
post_id int not null,
user_id int not null,
commenttext varchar(255) not null,
createdat datetime default current_timestamp,
foreign key(user_id) references users(user_id),
foreign key(post_id) references posts(post_id)
);


create table likes(
like_id int primary key,
user_id int not null,
post_id int not null,
likedat datetime default current_timestamp,
foreign key(user_id) references users(user_id),
foreign key(post_id) references posts(post_id)
);

desc user_info;
alter table users add column phone_number char(10);
alter table users modify fullname varchar(50);
alter table users change column username user_name varchar(30) unique not null;
alter table users drop column phone_number;

alter table users rename to user_info;

truncate table likes;
drop table likes;
desc likes;