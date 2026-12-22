create database flipkart;
use flipkart;

CREATE TABLE Products (
    ProductID INT PRIMARY KEY auto_increment,
    ProductName VARCHAR(100) NOT NULL,
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    Stock INT,
    CreatedAt DATE,
    IsAvailable BOOLEAN
);

-- =========================================
-- 2. INSERT 20 PRODUCTS
-- =========================================y

INSERT INTO Products VALUES
(1, 'iPhone 15', 'Electronics', 80000, 10, '2024-01-10', TRUE),
(2, 'Samsung S24', 'Electronics', 75000, 15, '2024-02-15', TRUE),
(3, 'Dell Laptop', 'Electronics', 65000, 5, '2023-12-01', TRUE),
(4, 'HP Laptop', 'Electronics', 60000, 7, '2023-11-20', TRUE),
(5, 'Office Chair', 'Furniture', 7000, 20, '2024-03-05', TRUE),
(6, 'Study Table', 'Furniture', 12000, 8, '2024-03-12', TRUE),
(7, 'Water Bottle', 'Accessories', 500, 50, '2024-01-01', TRUE),
(8, 'Backpack', 'Accessories', 1500, 30, '2024-02-01', TRUE),
(9, 'Smart Watch', 'Electronics', 15000, 12, '2024-04-01', TRUE),
(10, 'Bluetooth Speaker', 'Electronics', 3000, 25, '2024-04-10', TRUE),
(11, 'Notebook', 'Stationery', 50, 100, '2024-01-05', TRUE),
(12, 'Pen Pack', 'Stationery', 100, 200, '2024-01-08', TRUE),
(13, 'Gaming Mouse', 'Electronics', 2000, 18, '2023-10-10', TRUE),
(14, 'Keyboard', 'Electronics', 2500, 22, '2023-09-15', TRUE),
(15, 'Monitor', 'Electronics', 18000, 6, '2023-08-20', TRUE),
(16, 'Sofa', 'Furniture', 35000, 3, '2023-07-01', TRUE),
(17, 'Dining Table', 'Furniture', 40000, 2, '2023-06-10', FALSE),
(18, 'Headphones', 'Electronics', 5000, 14, '2024-05-01', TRUE),
(19, 'Coffee Mug', 'Accessories', 300, 60, '2024-05-05', TRUE),
(20, 'Tablet', 'Electronics', 30000, 9, '2024-06-01', TRUE);


select * from Products;

select ProductName, Price from Products;


select * from Products where stock>10;

select * from Products where stock<10;
select productname as low_price_products from Products where stock<10;

select * from products where price>10000;
select productname as costly_products from products where price>10000;

select * from products where price<1000;

select * from products where productid=1;



select * from products where price between 10000 and 20000;
select productname, price  from products where stock between 20 and 40;

select * from products where productname like 's%';
select * from products where productname like 'b%';
select * from products where productname like '%e';
select * from products where productname like '%i%';
select * from products where productname like '_a%';
select * from products where productname like '%l_';


select * from products where category not in ("electronics", "accessories");
select * from products where category in ("electronics", "accessories");


select * from products order by price;

select * from products order by price desc ;

select * from products order by stock;

select * from products  where category in ("electronics", "accessories") order by stock desc;

select distinct category from products;
select distinct price from products order by price;

select * from products order by price limit 10;
select * from products order by price desc limit 2;

select max(price) as highest_price from products;
select min(price) as lowest_price from products;
select avg(price) as average_price from products;
select count(*) as count_of_products from products;
select sum(price) as sum_of_products from products;



select category, count(*) as productcount from products group by category;
select category, max(price) as max_price from products group by category;
select category, min(price) as min_price from products group by category;
select category, sum(price) as sum_of_product, sum(stock) as stock_count, avg(price) as average_price from products group by category;
select category as item_type, avg(price) as avg_of_product from products group by category;



select category, count(*) as productcount from products group by category having productcount>5;
select category, max(price) as max_price from products group by category having max_price >20000;
select category, min(price) as min_price from products group by category having min_price<20000;
select category, sum(price) as sum_of_product from products group by category having sum_of_product<100000;
select category as item_type, avg(price) as avg_of_product from products group by category having avg_of_product>10000;


-- Arithmetic Operators ->   + - * /

select productname,price,price + (price*0.1) as Increased_price from products;
select productname,price,price - (price*0.1) as decreased_price from products;
select productname,price,price * 2 as Doubled_price from products;
select productname,price,price / 2 as Half_price from products; 
select productname,price,price % 18 as _price from products; 
-- select productname,price,floor(price / 2) as Half_price from products; (Floor)
-- select productname,price,ceil(price / 2) as Half_price from products;  (ceil)



-- comparison Operators -> =, <>, >, <,  is null, is not null

select * from products where category = 'furniture';
select * from products where category <> 'furniture';
select * from products where price > 25000;
select * from products where price < 15000 order by price;
select * from products where category is null;
select * from products where category is not null;


-- logical operators -> &(AND), |(OR), 

select * from products where price>10000 and stock>4;
select * from products where category='furniture' or category='Accessories' ;
select * from products where not category='furniture';

-- Bitwise operators -> & | ^ ~ << >> 

select 10 & 6 as BitwiseAND;
select 10 | 6 as BItwiseOR;
select 10 ^ 6 as BitwiseXOR;
select  ~8 as BitwiseNOT;
select 10>>2 as Rightshift;
select 10<<2 as Leftshift;

-- Assignmment operators -> :=

set @total := 500;
select @total as Assignedvalue;









