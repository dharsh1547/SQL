create database sales_management;
use sales_management;
create table productlines(
productlines varchar(50) primary key,
textdescription varchar(4000) default null,
htmldescription mediumtext default null,
image blob default null);

create table products(
productcode varchar(15) primary key,
productname varchar(70) not null,
productlines varchar(50) not null,
productsales varchar(10) not null,
productvendor varchar(50) not null,
productdescription text not null,
quantityinstock smallint not null,
buyprice decimal(10,2) not null,
mrp decimal(10,2) not null,
foreign key (productlines) references productlines(productlines)
);

create table offices(
officecode int primary key,
city varchar(50) not null,
phone varchar(50) not null,
addressline1 varchar(50) not null,
addressline2 varchar(50) default null,
state varchar(50) default null,
country varchar(50) not null,
postalcode varchar(15) not null,
territory varchar(10) not null);

create table employees(
employeenumber int primary key,
lastname varchar(50) not null,
firstname varchar(50) not null,
extension varchar(10) not null,
email varchar(100) not null,
officecode int not null,
reportsto int default null,
jobtitle varchar(50) not null,
foreign key (officecode) references offices(officecode),
foreign key (reportsto) references employees (employeenumber)
);

create table customers(
customernumber int primary key,
customername varchar(50) not null,
contactlastname varchar(50) not null,
contactfirstname varchar(50) not null,
phone varchar(50) not null,
addressline1 varchar(50) not null,
addressline2 varchar(50) default null,
city varchar(50) not null,
state varchar(50) default null,
postalcode varchar(15) default null,
country varchar(50) not null,
salesrepemployeenumber int default null,
creditlimit decimal(10,2) default null,
foreign key (salesrepemployeenumber) references employees (employeenumber)
);

create table orders(
ordernumber int primary key,
orderdate date not null,
requireddate date not null,
shippeddate date default null,
status varchar(15) not null,
comments text default null,
customernumber int not null,
foreign key (customernumber) references customers (customernumber)
);

create table orderdetails(
ordernumber int not null,
productcode varchar(15) not null,
quantityordered int not null,
priceeach decimal(10,2) not null,
orderlinenumber smallint not null,
primary key (ordernumber,productcode),
foreign key (ordernumber) references orders(ordernumber),
foreign key (productcode) references products(productcode)
);

create table payments(
customernumber int not null,
checknumber varchar(50) not null,
paymentdate date not null,
amount decimal (10,2) not null,
primary key (customernumber, checknumber),
foreign key (customernumber) references customers(customernumber)
);

insert into productlines (productlines, textdescription, htmldescription, image)
values
('classical cars','classical automobiles','<p>classic automoniles</p>', null),
('motorcycles','motorbikes and scooters','<p> motorbikes and scooters</p>', null),
('planes','aircrafts of various sizes','<p> aircrafts of various sizes</p>', null),
('ships','passenger and freight ships','<p> passenger and freight ships </p>', null);

insert into products (productcode ,productname, productlines, productsales, productvendor, productdescription, quantityinstock, buyprice, mrp)
values
('P001','Wireless Mouse','Electronics','1500','LogiTech','Ergonomic wireless mouse with USB receiver','200','500','799'),
('P002','Bluetooth Speaker','Electronics','3000','JBL','Portable speaker with deep bass and waterproof design','150','1200','1999'),
('P003','Running Shoes','Footwear','5000','Nike','Lightweight running shoes with breathable material','100','2500','3999'),
('P004','Coffee Maker','Home Appliances','2500','Philips','Automatic coffee maker with programmable settings','80','3500','4999'),
('P005','Smart Watch','Wearables','4000','Apple','Advanced smartwatch with fitness tracking and notifications','60','15000','19999');

insert into customers (customernumber, customername, contactlastname, contactfirstname, phone, addressline1, addressline2, city, state, postalcode, country, salesrepemployeenumber, creditlimit)
values
('001','Arun Traders','Kumar','Arun','9876543210','12 MG Road','Near City Mall','Chennai','Tamil Nadu','600001','India','E101','500000'),
('002','Bright Stores','Sharma','Riya','9123456780','45 Park Street','2nd Floor','Kolkata','West Bengal','700016','India','E102','300000'),
('003','Green Mart','Patel','Raj','9988776655','78 Lake View','Opp Garden','Ahmedabad','Gujarat','380015','India','E103','450000'),
('004','Urban Bazaar','Singh','Aman','9090909090','22 Sector 18','Block B','Noida','Uttar Pradesh','201301','India','E104','600000'),
('005','Daily Needs','Reddy','Sita','9012345678','9 Main Road','Near Temple','Hyderabad','Telangana','500001','India','E105','350000');

insert into offices (officecode, city, phone, addressline1, addressline2, state, country, postalcode, territory)
values
('O001','Chennai','04412345678','10 Anna Salai','Near LIC Building','Tamil Nadu','India','600002','South'),
('O002','Mumbai','02287654321','25 Marine Drive','Opp Sea Face','Maharashtra','India','400001','West'),
('O003','Delhi','01123456789','50 Connaught Place','Block A','Delhi','India','110001','North'),
('O004','Kolkata','03398765432','75 Park Street','3rd Floor','West Bengal','India','700016','East'),
('O005','Bangalore','08034567890','18 MG Road','Near Metro Station','Karnataka','India','560001','South');

insert into employees (employeenumber, lastname, firstname, extension, email, officecode, reportsto, jobtitle)
values
('E101','Kumar','Arun','x101','arun.kumar@example.com','O001','E105','Sales Manager'),
('E102','Sharma','Riya','x102','riya.sharma@example.com','O002','E105','Sales Executive'),
('E103','Patel','Raj','x103','raj.patel@example.com','O003','E106','Marketing Manager'),
('E104','Singh','Aman','x104','aman.singh@example.com','O004','E106','HR Manager'),
('E105','Reddy','Sita','x105','sita.reddy@example.com','O005',NULL,'General Manager');

insert into orders (ordernumber, orderdate, requireddate, shippeddate, status, comments, customernumber)
values
('O1001','2024-01-10','2024-01-20','2024-01-15','Shipped','Delivered on time','C001'),
('O1002','2024-02-05','2024-02-15','2024-02-14','Shipped','Slight delay due to weather','C002'),
('O1003','2024-03-01','2024-03-10',NULL,'Pending','Awaiting shipment','C003'),
('O1004','2024-03-12','2024-03-22','2024-03-20','Shipped','Delivered successfully','C004'),
('O1005','2024-04-01','2024-04-10',NULL,'Cancelled','Order cancelled by customer','C005');

insert into orderdetails (ordernumber, productcode, quantityordered, priceeach, orderlinenumber)
values
('O1001','P001','2','500','1'),
('O1001','P002','1','1200','2'),
('O1002','P003','3','2500','1'),
('O1003','P004','1','3500','1'),
('O1004','P005','2','15000','1');

insert into payments (customernumber, checknumber, paymentdate, amount)
values
('C001','CHK1001','2024-01-18','1500'),
('C002','CHK1002','2024-02-16','3000'),
('C003','CHK1003','2024-03-05','2500'),
('C004','CHK1004','2024-03-21','4000'),
('C005','CHK1005','2024-04-08','3500');

select * from productlines;

select productname,productlines,productsales,productvendor,mrp
from products;

select productname,productlines,productsales,productvendor,mrp
from products 
where buyprice > 80;

select productname,productlines,productsales,productvendor,mrp
from products 
where buyprice > 80 and productlines = 'classic cars';

select productname,productlines,productsales,productvendor,mrp
from products 
order by buyprice;

select productname,productlines,productsales,productvendor,mrp
from products 
order by buyprice desc;

select productname,productlines,productsales,productvendor,mrp
from products 
order by buyprice desc
limit 5;

select count(*) 
from products;

select count(*) as total_product
from products;

select sum(amount) as total_amount
from payments;

select avg(buyprice) as avg_price
from products;

select min(buyprice) as cheapest,
max(buyprice) as costliest
from products;

select count(*) as order_2024
from orders
where year (orderdate) = 2024;

select sum(amount) as total_paid
from payments
where customernumber = 001;

select productname, count(*) as total_productname
from products
group by productname;

select customernumber, sum(amount) as total_payment
from payments
group by customernumber;

select customernumber, sum(amount) as total_payment
from payments
group by customernumber
having total_payment > 50000;

 




