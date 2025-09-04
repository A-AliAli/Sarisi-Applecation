create database sarisi;
use sarisi;

create table employee(
	ssn int primary key,
    employeeName varchar(32),
    age int,
    address varchar(32),
    phone varchar(32),
    supervisor int,
    hiringDate date
);

alter table employee add foreign key (supervisor) references employee(ssn) on update cascade;


create table branchEmployee( 
	employee int,
    branch varchar(32),
    salary real,
    primary key(employee, branch),
    foreign key (employee) references employee(ssn) on update cascade on delete cascade
);
alter table branchEmployee add foreign key (branch) references branch(address) on update cascade;

INSERT INTO branchEmployee (employee, branch, salary) VALUES
(223456789, 'Surda', 3500);

insert into branch()
values("Ramallah", "02-2957016", 123456789),
("Surda", "02-2977017", 223456789);

INSERT INTO delivery (employee, salary) VALUES
(456789012, 4200),
(678901234, 3700),
(789012345, 3500),
(112345678, 4000);

INSERT INTO warehouseEmployee (employee, warehouse, salary) VALUES
(223456789, 'Ramallah', 4600),
(334567890, 'Surda', 4100),    
(556789012, 'Ramallah', 3700), 
(667890123, 'Surda', 3800),
(901234567, 'Surda', 4000);

create table warehouseEmployee(
	employee int,
    warehouse varchar(32),
    salary real,
    primary key(employee, warehouse),
    foreign key (employee) references employee(ssn) on update cascade on delete cascade
);
alter table warehouseEmployee add foreign key (warehouse) references warehouse(address) on update cascade;

create table delivery(
	employee int,
    salary real,
    primary key(employee),
    foreign key (employee) references employee(ssn) on update cascade on delete cascade
);

create table car(
	plateNumber varchar(32) primary key,
    purchaseDate date,
    warehouse varchar(32),
    foreign key (warehouse) references warehouse(address) on update cascade
);

create table delievery_order(
	orderId int primary key,
    employee int,
    car varchar(32),
    price int,
    address varchar(32),
    customerName varchar(32),
    foreign key (employee) references delivery(employee) on update cascade,
    foreign key (car) references car(plateNumber) on update cascade 
);

create table warehouse(
	address varchar(32) primary key,
    landline varchar(32),
    capacity int,
    space int,
    manager int
);

alter table warehouse add foreign key (manager) references employee(ssn) on update cascade;

create table branch(
	address varchar(32) primary key,
    landline varchar(32),
    manager varchar(32)
);
alter table branch add foreign key (manager) references employee(ssn) on update cascade;

create table customer(
	phone varchar(32) primary key,
    address varchar(32),
    customerName varchar(32)
);

create table supplier(
	ssn int primary key,
    supplierName varchar(32),
    company varchar(32),
    address varchar(32)
);



create table product(
	id int primary key,
    productName varchar(32),
    quantity int,
    price real
);

create table supplier_warehouse(
	supplier int,
    warehouse varchar(32),
    product int,
    supplyDate date,
    primary key(supplier, warehouse, product),
    foreign key (supplier) references supplier(ssn) on update cascade,
    foreign key (warehouse) references warehouse(address) on update cascade,
    foreign key (product) references product(id) on update cascade
);


create table warehouse_branch(
	branch varchar(32),
    warehouse varchar(32),
    product int,
    moveDate varchar(32),
    primary key(branch, warehouse, product),
    foreign key (branch) references branch(address) on update cascade,
    foreign key (warehouse) references warehouse(address) on update cascade,
    foreign key (product) references product(id) on update cascade
);

create table manager(
	passwd varchar(32)
);

insert into manager()
values("kareem");




INSERT INTO employee (ssn, employeeName, age, address, phone, supervisor, hiringDate) VALUES
(123456789, 'Ahmed Al-Farsi', 35, 'Ramallah', '059-123-4567', NULL, '2019-06-15'),
(234567890, 'Fatima Khalil', 28, 'Nablus', '056-234-5678', 123456789, '2015-09-23'),
(345678901, 'Hassan Mansour', 42, 'Sinjle', '059-345-6789', 123456789, '2013-03-12'),
(456789012, 'Layla Ahmed', 50, 'Nablus', '056-456-7890', 345678901, '2012-01-25'),
(567890123, 'Mohammad Saeed', 37, 'Terah', '059-567-8901', 345678901, '2012-11-05'),
(678901234, 'Aisha Jibril', 45, 'Tulkarm', '056-678-9012', 123456789, '2015-08-19'),
(789012345, 'Omar Rahman', 30, 'Qalqilya', '059-789-0123', 567890123, '2017-02-27'),
(890123456, 'Zainab Yusuf', 55, 'Irsal', '056-890-1234', 456789012, '2010-04-30'),
(901234567, 'Yousef Nader', 33, 'Salfit', '059-901-2345', 678901234, '2014-07-14'),
(112345678, 'Mariam Hasan', 29, 'Nablus', '056-112-3456', 789012345, '2019-10-20');

-- Insert 20 more employees into the employee table
INSERT INTO employee (ssn, employeeName, age, address, phone, supervisor, hiringDate) VALUES
(323456789, 'Fadi Qadri', 29, 'Nablus', '059-323-4567', 123456789, '2020-01-10'),
(434567890, 'Nadia Ismail', 33, 'Ramallah', '056-434-5678', 234567890, '2019-04-18'),
(545678901, 'Karim Suleiman', 37, 'Irsal', '059-545-6789', 345678901, '2018-07-22'),
(656789012, 'Leila Barakat', 28, 'Ien Mosbah', '056-656-7890', 456789012, '2021-05-14'),
(767890123, 'Samir Habash', 40, 'Surda', '059-767-8901', 567890123, '2017-11-09'),
(878901234, 'Maha Darwish', 31, 'Nablus', '056-878-9012', 123456789, '2016-03-27'),
(989012345, 'Tamer Halabi', 35, 'Ramallah', '059-989-0123', 234567890, '2015-02-12'),
(101112345, 'Zaina Hani', 39, 'Sinjle', '056-101-1234', 123456789, '2014-05-15'),
(121314567, 'Rasha Amjad', 34, 'Nablus', '059-121-3456', 567890123, '2013-10-22'),
(131415678, 'Hussein Kamel', 32, 'Surda', '056-131-4567', 678901234, '2012-08-19'),
(141516789, 'Hind Mustafa', 26, 'Nablus', '059-141-5678', 123456789, '2022-12-14'),
(151617890, 'Mustafa Ali', 30, 'Ramallah', '056-151-6789', 234567890, '2021-09-10'),
(161718901, 'Yara Adnan', 36, 'Irsal', '059-161-7890', 345678901, '2020-06-30'),
(171819012, 'Salem Tawfiq', 41, 'Terah', '056-171-8901', 456789012, '2019-03-25'),
(181920123, 'Lubna Anwar', 27, 'Surda', '059-181-9012', 567890123, '2018-11-18'),
(192021234, 'Othman Bashir', 38, 'Nablus', '056-192-0123', 123456789, '2017-05-22'),
(202122345, 'Reem Fareed', 42, 'Ramallah', '059-202-1234', 234567890, '2016-07-29'),
(212223456, 'Firas Zayed', 30, 'Irsal', '056-212-2345', 345678901, '2015-12-16'),
(222324567, 'Abeer Omar', 33, 'Sinjle', '059-222-3456', 456789012, '2014-01-20'),
(232425678, 'Zain Maher', 35, 'Sinjle', '056-232-4567', 567890123, '2013-04-27');


select * from employee;

INSERT INTO employee (ssn, employeeName, age, address, phone, supervisor, hiringDate) VALUES
(223456789, 'Khaled Ibrahim', 40, 'Nablus', '059-223-4567', NULL, '2011-07-22'),
(334567890, 'Noura Abed', 31, 'Ramallah', '056-334-5678', 123456789, '2016-10-12'),
(445678901, 'Sami Hamed', 46, 'Irsal', '059-445-6789', 123456789, '2004-04-05'),
(556789012, 'Dana Qasim', 27, 'Ien Mosbah', '056-556-7890', 345678901, '2018-02-15'),
(667890123, 'Rami Taha', 38, 'Surda', '059-667-8901', 345678901, '2013-11-09'),
(778901234, 'Hiba Kamal', 29, 'Nablus', '056-778-9012', 123456789, '2019-06-23'),
(889012345, 'Amir Fares', 53, 'Ramallah', '059-889-0123', 567890123, '1996-05-17'),
(990123456, 'Lina Yasin', 34, 'Irsal', '056-990-1234', 456789012, '2015-08-30'),
(101234567, 'Bilal Nassar', 36, 'Ien Mosbah', '059-101-2345', 678901234, '2011-03-22'),
(212345678, 'Salma Khatib', 32, 'Surda', '056-212-3456', 789012345, '2017-12-01');

select * from employee;

INSERT INTO warehouseEmployee (employee, warehouse, salary) VALUES
(141516789, 'Ramallah', 3000),
(151617890, 'Surda', 3100),  
(161718901, 'Ramallah', 3200), 
(171819012, 'Surda', 3300),    
(181920123, 'Ramallah', 3400), 
(192021234, 'Surda', 3500),    
(202122345, 'Ramallah', 3600), 
(212223456, 'Surda', 3700),    
(222324567, 'Ramallah', 3800), 
(232425678, 'Surda', 3900);

insert into product()
values
(125001456, 'white board marker (red)', 5, 1.3),
(125001457, 'white board marker (blue)', 5, 1.3),
(125001458, 'white board marker (green)', 5, 1.3),
(115049912, 'oil pastel disney colors', 10, 3.8),
(115042011, 'dry pastel chalks', 10, 14.9),
(177030138, 'wood burner', 2, 17.0),
(177019609, 'circular wood', 20, 2.0),
(122009745, 'blue pen', 10, 0.5),
(104023102, 'stapler 26/6', 5, 6.0),
(144659911, 'colorful cardboard ream', 5, 6.3),
(144669921, 'white cardboard', 5, 0.8),
(144669931, 'colorful cardboard 70 * 100', 5, 1.0),
(144669985, 'biscuit paper 70 * 50', 5, 2.3),
(177030192, 'colorful sol paper', 5, 2.8),
(115102301, 'glass colors', 10, 7.8),
(177030224, 'canvos board 15 * 15', 5, 5.5),
(177030225, 'canvos board 20 * 15', 5, 5.5),
(890037255, 'wood stand', 5, 3.5),
(104179905, 'blue board eraser', 10, 1.5),
(177019931, 'mosaic 1kg', 5, 26.0),
(177010111, 'felt paper A4', 10, 7.0),
(104009921, 'plastic scalpel', 10, 1.5),
(177030150, 'Gypsum 1kg', 2, 3.4),
(177030152, 'Gypsum mold middile', 2, 4.5),
(214719932,'AA 1.5v bettery 4', 5, 3.0),
(214719933, 'AAA 1.5v bettery 4', 5, 3.0);

insert into product()
values(201509951, 'Flip Chart Paper', 7, 25), 
(104180377,'catroon 2 pocket file EAGLE ',2,2.5),
(138109903,'Flip copyBook A5',3,1.2),
(144659916,'light colored cartoon A5',5,27),
(125001426,'black flowmaster STA',10,1.1),
(125001427,'red flowmaster STA',10,1.1),
(125001428,'blue flowmaster STA',10,1.1),
(125001429,'green flowmaster STA',10,1.1),
(144600901,'copier paper 80 XEROX ream',8,15),
(123029968,'yellow pencil Orbit Dozen',2,4),
(115189940,'eraser rubber/30 Admiral',5,8),
(121009940,'8 admiral crown pens',6,8),
(890035575,'wireless mouse',4,65),
(115174902,'sharpaner circular EISEN/20',6,8),
(214710106,'Durecell batteries AAA 8 pack',7,22),
(214710110,'Durecell batteries AA /8',3,22),
(104072006,'memostick 75*75 400 paper',4,8),
(104094303,'UHU stick 21g',8,5),
(104330164,'transparent stick',1,4),
(104300719,'UNO boxfile red 8cm',2,7),
(104300749,'UNO boxfile red 5cm',6,7),
(890037251,'calculator DELI-M01420',3,28),
(122009746,'Admiral PANDA blue pen',4,2.5),
(122009747,'Admiral PANDA red pen',6,9),
(122009748,'Admiral PANDA black pen',2,0.8),
(124009915,'yellow marker neon INEPLUS',3,9),
(124009916,'blue marker neon INEPLUS',5,2.3);

INSERT INTO supplier (ssn, supplierName, company, address) VALUES
(101112113, 'Ali Mustafa', 'Palestine Supplies Co.', 'Ramallah'),
(202223224, 'Sara Ahmed', 'Kangro', 'Nablus'),
(303334335, 'Omar Hassan', 'Jericho Goods', 'Jericho'),
(404445446, 'Layla Khalil', 'Hebron Supplies', 'Hebron'),
(505556557, 'Yousef Saleh', 'Nablus Traders', 'Nablus'),
(606667668, 'Mona Jibril', 'lineplus', 'Ramallah'),
(707778779, 'Tariq Saeed', 'admirad', 'Ramallah'),
(808889890, 'Amina Karim', 'XEROX', 'Tulkarm'),
(909990991, 'Hassan Nader', 'STA', 'Nablus'),
(111213214, 'Nadia Hamad', 'Salfit Resources', 'Salfit');

select * from supplier_warehouse;


select * from supplier;

insert into supplier_warehouse(supplier, warehouse, product, supplyDate)
values(909990991, 'Ramallah');

insert into warehouse()
values ('Surda', '02-2987015', 500, 300, 223456789);



INSERT INTO Car (plateNumber, purchaseDate, warehouse) VALUES
('1234H', '2022-03-15', 'Ramallah'),
('5678B', '2021-06-22', 'Surda'),
('9101H', '2020-11-10', 'Ramallah'),
('1121K', '2019-08-05', 'Surda');

insert into supplier_warehouse(supplier, warehouse, product, supplyDate)
values
(505556557,'Surda',104079901,'2024-02-27'),
(404445446,'Surda',138109903,'2024-01-26'),
(404445446,'Surda',122009746,'2024-05-25');

select * from supplier_warehouse;

select count(e.employee)
from branchemployee e;

select count(e.employee)
from delivery e;

select count(e.employee)
from warehouseemployee e;

select * from warehouse_branch;


insert into delievery_order() values
(123, 112345678, '1121K', 258.0, "Nablus", "2024-5-28"),
(124, 456789012, '5678B', 150.0, "Ramallah", "2024-5-27"),
(125, 678901234, '9101H', 312.0, "Terah", "2024-5-19"),
(126, 789012345, '1234H', 600.0, "Sinjle", "2024-5-30"),
(127, 112345678, '1121K', 2430.0, "Hebron", "2024-5-10"),
(128, 456789012, '5678B', 200.0, "Tulkarm", "2024-5-5"),
(129, 112345678, '1121K', 420.0, "Nablus", "2024-5-16");

-- Insert data into the customer table

-- Insert 50 unique customers into the customer table
INSERT INTO customer (phone, address, customerName) VALUES
('059-876-5432', 'Ramallah', 'Ahmad Salim'),
('056-234-5678', 'Nablus', 'Fatima Khalil'),
('059-123-4567', 'Irsal', 'Hassan Omar'),
('056-345-6789', 'Terah', 'Lina Youssef'),
('059-234-5678', 'Sinjle', 'Mohammed Ali'),
('056-456-7890', 'Ramallah', 'Sara Tamer'),
('059-345-6789', 'Nablus', 'Ayman Hussein'),
('056-567-8901', 'Irsal', 'Reem Ibrahim'),
('059-456-7890', 'Terah', 'Khaled Nader'),
('056-678-9012', 'Sinjle', 'Nour Hanif'),
('059-567-8903', 'Ramallah', 'Rami Ziad'),
('056-789-0124', 'Nablus', 'Mariam Adel'),
('059-678-9015', 'Irsal', 'Salma Saeed'),
('056-890-1236', 'Terah', 'Tariq Jamal'),
('059-789-0127', 'Sinjle', 'Yasmin Hadi'),
('056-901-2348', 'Ramallah', 'Zainab Bilal'),
('059-890-1239', 'Nablus', 'Samir Karam'),
('056-012-3450', 'Irsal', 'Huda Fares'),
('059-901-2341', 'Terah', 'Nabil Raed'),
('056-123-4562', 'Sinjle', 'Alaa Anwar'),
('059-012-3453', 'Ramallah', 'Nadia Waleed'),
('056-234-5674', 'Nablus', 'Omar Sami'),
('059-123-4565', 'Irsal', 'Sahar Maher'),
('056-345-6786', 'Terah', 'Ibrahim Youssef'),
('059-234-5677', 'Sinjle', 'Mona Fadi'),
('056-456-7898', 'Ramallah', 'Laila Tariq'),
('059-345-6780', 'Nablus', 'Nasser Zaki'),
('056-567-8902', 'Irsal', 'Dina Adel'),
('059-456-7893', 'Terah', 'Fouad Hani'),
('056-678-9014', 'Sinjle', 'Rania Sameer'),
('059-567-8905', 'Ramallah', 'Ismail Hamid'),
('056-789-0126', 'Nablus', 'Rasha Sami'),
('059-678-9018', 'Irsal', 'Ziad Rami'),
('056-890-1231', 'Terah', 'Farah Zaki'),
('059-789-0120', 'Sinjle', 'Adel Karim'),
('056-901-2343', 'Ramallah', 'Lamis Fadel'),
('059-890-1235', 'Nablus', 'Ayman Shadi'),
('056-012-3457', 'Irsal', 'Jamal Amer'),
('059-901-2349', 'Terah', 'Rana Omar'),
('056-123-4561', 'Sinjle', 'Yousef Sami'),
('059-012-3452', 'Ramallah', 'Hiba Farid'),
('056-234-5679', 'Nablus', 'Khalid Rashid'),
('059-123-4568', 'Irsal', 'Ola Nabil'),
('056-345-6785', 'Terah', 'Kareem Saleh'),
('059-234-5676', 'Sinjle', 'Nada Rafiq'),
('056-456-7891', 'Ramallah', 'Tarek Yassin'),
('059-345-6784', 'Nablus', 'Mira Ameen'),
('056-567-8906', 'Irsal', 'Riyad Sameer'),
('059-456-7895', 'Terah', 'Sahar Aziz'),
('056-678-9013', 'Sinjle', 'Mariam Wael');


select * from branch;
select * from branchemployee;
select * from car;
select * from delievery_order;
select * from delivery;
select * from employee;
select * from manager;
select * from product;
select * from supplier;
select * from supplier_warehouse;
select * from warehouse;
select * from warehouse_branch;
select * from warehouseemployee;

insert into warehouse_branch() values
('Ramallah', 'Ramallah', 104009921,'2024-5-17'),
('Ramallah', 'Ramallah', 104023102,'2024-5-17'),
('Ramallah', 'Ramallah', 104072006,'2024-5-17'),
('Ramallah', 'Ramallah', 104079901,'2024-5-17'),
('Ramallah', 'Ramallah', 104094303,'2024-5-17'),
('Ramallah', 'Ramallah', 104179905,'2024-5-17'),
('Ramallah', 'Ramallah', 104180377,'2024-5-17'),
('Ramallah', 'Ramallah', 104300719,'2024-5-17'),
('Ramallah', 'Ramallah', 104300749,'2024-5-17'),
('Ramallah', 'Ramallah', 104330164,'2024-5-17'),
('Ramallah', 'Ramallah', 104349902,'2024-5-17'),
('Ramallah', 'Ramallah', 104349921,'2024-5-17'),
('Ramallah', 'Ramallah', 115021003,'2024-5-17'),
('Ramallah', 'Ramallah', 115042011,'2024-5-17'),
('Ramallah', 'Ramallah', 115049912,'2024-5-17'),
('Ramallah', 'Ramallah', 115102301,'2024-5-17'),
('Ramallah', 'Ramallah', 115174902,'2024-5-17'),
('Ramallah', 'Ramallah', 115189940,'2024-5-17');

insert into warehouse_branch() values
('Surda', 'Surda', 121009940,'2024-5-28'),
('Surda', 'Surda', 122001512,'2024-5-28'),
('Surda', 'Surda', 122001513,'2024-5-28'),
('Surda', 'Surda', 122009741,'2024-5-28'),
('Surda', 'Surda', 122009745,'2024-5-28'),
('Surda', 'Surda', 122009746,'2024-5-28'),
('Surda', 'Surda', 122009747,'2024-5-28'),
('Surda', 'Surda', 122009748,'2024-5-28'),
('Surda', 'Surda', 122009863,'2024-5-28'),
('Surda', 'Surda', 123029968,'2024-5-28'),
('Surda', 'Surda', 124009915,'2024-5-28'),
('Surda', 'Surda', 124009916,'2024-5-28'),
('Surda', 'Surda', 124009917,'2024-5-28'),
('Surda', 'Surda', 124009918,'2024-5-28'),
('Surda', 'Surda', 125001426,'2024-5-28'),
('Surda', 'Surda', 125001427,'2024-5-28'),
('Surda', 'Surda', 125001428,'2024-5-28'),
('Surda', 'Surda', 125001429,'2024-5-28'),
('Surda', 'Surda', 125001455,'2024-5-28'),
('Surda', 'Surda', 125001456,'2024-5-28'),
('Surda', 'Surda', 125001457,'2024-5-28'),
('Surda', 'Surda', 125001458,'2024-5-28');


select * from branch;
select * from branchemployee;
select * from car;
select * from customer;
select * from delievery_order;
select * from delivery;
select * from employee;
select * from manager;
select * from product;
select * from supplier;
select * from supplier_warehouse;
select * from warehouse;
select * from warehouse_branch;
select * from warehouseemployee;

select b.address, b.landline, e.employeeName as manager
from branch b, employee e
where b.manager = e.ssn;

update branch b 
set b.landline = newLandLine  
where b.address = branch.getAddress();


insert into branch()
values("test", "123456", 101234567);

insert into branch()
values("test", "0258963", (select e.ssn
from employee e
where e.employeeName = 'Zaina Hani')
);

select * from employee;
select * from delievery_order;

delete 
from employee
where ssn = 123210;

select *
from employee e, branchemployee b
where e.ssn = b.employee;

delete
from employee
where ssn = 12310;

select *
from employee e, warehouseemployee w
where w.employee = e.ssn;

select * 
from delivery d, employee e
where d.employee = e.ssn;

select * from delievery_order;

select o.orderId, e.employeeName, o.car, o.price,  o.address, o.customerName
from delivery d, delievery_order o, employee e
where d.employee = o.employee and d.employee = e.ssn;

select b.address, count(e.employee)
from branch b, branchemployee e
group by b.address;

select w.address, count(e.employee)
from warehouse w, warehouseemployee e
group by w.address;

select w.address, w.landline, e.employeeName, w.capacity, w.space
from warehouse w, employee e
where w.manager = e.ssn;

select * from warehouseemployee , employee where employee = ssn;

select * from warehouse;



select b.address, count(e.employee)
from branch b, branchemployee e
where b.address = e.branch
group by b.address;

select * from branch;

select * from branchemployee;


select * from delievery_order;

select o.orderId, e.employeeName, o.car, o.price, o.address, o.orderDate, o.customer
from delievery_order o, employee e
where o.employee = e.ssn;

ALTER TABLE delievery_order 
CHANGE customerName orderDate varchar(32);

alter table delievery_order add column customer varchar(32);

update delievery_order
set customer = 'Ali Ali'
where orderId = 129; 

select * from employee;
select * from delivery;
select * from delievery_order;

insert into employee()
values(111111, 'test employee', 23, 'Salfeet', '056-999-586', 678901234, '2024-6-2');

insert into delivery()
values(111111, 2300.0);

insert into delievery_order()
values(130, 111111, '9101H', 300, 'Salfeet', '2024-6-5', 'Sammeh');

update delievery_order
set employee = (select ssn
from employee e 
where e.employeeName = 'Omar Rahman'
)
where orderId = 130;


select * from customer;
select * from delievery_order;
select * from employee;

select sum(price) as orders
from delievery_order
where orderDate like "2024-5-%";

select count(supplier) as supplied
from supplier_warehouse
where supplyDate like "2024-05-%";

select count(phone) as customer
from customer;

insert into delievery_order() values
(131, 111111, '1121K', 420, 'Tulkarm', '2024-3-5', 'Mohammad Kamal'),
(132, 112345678, '1234H', 350, 'Ramallah', '2024-3-10', 'Amina Ahmad'),
(133, 456789012, '5678B', 500, 'Nablus', '2024-3-12', 'Yousef Zayed'),
(134, 678901234, '9101H', 620, 'Jenin', '2024-3-15', 'Hala Fares'),
(135, 789012345, '1121K', 280, 'Hebron', '2024-3-18', 'Omar Saeed'),
(136, 111111, '1234H', 400, 'Jericho', '2024-3-20', 'Layla Hamdan'),
(137, 112345678, '5678B', 300, 'Bethlehem', '2024-3-25', 'Sami Jaber'),
(138, 456789012, '9101H', 550, 'Qalqilya', '2024-3-28', 'Mona Nassar'),
(139, 678901234, '1121K', 470, 'Salfit', '2024-3-30', 'Hassan Younis'),
(140, 789012345, '1234H', 320, 'Tubas', '2024-4-2', 'Fadi Khalil'),
(141, 111111, '5678B', 390, 'Tulkarm', '2024-4-5', 'Nadine Rashid'),
(142, 112345678, '9101H', 430, 'Ramallah', '2024-4-7', 'Lina Amjad'),
(143, 456789012, '1121K', 360, 'Nablus', '2024-4-10', 'Kareem Salah'),
(144, 678901234, '1234H', 490, 'Jenin', '2024-4-12', 'Noor Azzam'),
(145, 789012345, '5678B', 310, 'Hebron', '2024-4-15', 'Sara Jihad'),
(146, 111111, '9101H', 520, 'Jericho', '2024-4-18', 'Hatem Rami'),
(147, 112345678, '1121K', 270, 'Bethlehem', '2024-4-20', 'Dana Issa'),
(148, 456789012, '1234H', 580, 'Qalqilya', '2024-4-23', 'Fayez Adnan'),
(149, 678901234, '5678B', 460, 'Salfit', '2024-4-25', 'Manal Tariq'),
(150, 789012345, '9101H', 340, 'Tubas', '2024-4-28', 'Zaid Maher'),
(151, 111111, '1121K', 410, 'Tulkarm', '2024-5-2', 'Rana Sameer'),
(152, 112345678, '1234H', 370, 'Ramallah', '2024-5-4', 'Bilal Ahmad'),
(153, 456789012, '5678B', 530, 'Nablus', '2024-5-6', 'Mira Nabeel'),
(154, 678901234, '9101H', 290, 'Jenin', '2024-5-8', 'Yara Said'),
(155, 789012345, '1121K', 540, 'Hebron', '2024-5-10', 'Adel Hisham'),
(156, 111111, '1234H', 300, 'Jericho', '2024-5-12', 'Lama Rafat'),
(157, 112345678, '5678B', 450, 'Bethlehem', '2024-5-14', 'Salma Anwar'),
(158, 456789012, '9101H', 320, 'Qalqilya', '2024-5-16', 'Basil Omar'),
(159, 678901234, '1121K', 510, 'Salfit', '2024-5-18', 'Rima Wael'),
(160, 789012345, '1234H', 350, 'Tubas', '2024-5-20', 'Osama Iyad'),
(161, 111111, '5678B', 490, 'Tulkarm', '2024-5-22', 'Dina Khaled'),
(162, 112345678, '9101H', 380, 'Ramallah', '2024-5-24', 'Farah Jameel'),
(163, 456789012, '1121K', 470, 'Nablus', '2024-5-26', 'Hassan Khalil'),
(164, 678901234, '1234H', 310, 'Jenin', '2024-5-28', 'Leila Hamed'),
(165, 789012345, '5678B', 520, 'Hebron', '2024-5-30', 'Amal Naser'),
(166, 111111, '9101H', 280, 'Jericho', '2024-3-2', 'Karim Fathi'),
(167, 112345678, '1121K', 430, 'Bethlehem', '2024-3-4', 'Nour Samer'),
(168, 456789012, '1234H', 360, 'Qalqilya', '2024-3-6', 'Sahar Raed'),
(169, 678901234, '5678B', 490, 'Salfit', '2024-3-8', 'Tamer Wael'),
(170, 789012345, '9101H', 310, 'Tubas', '2024-3-11', 'Lina Tareq');




select * from branch;
select * from branchemployee;
select * from car;
select * from customer;
select * from delievery_order;
select * from delivery;
select * from employee;
select * from manager;
select * from product;
select * from supplier;
select * from supplier_warehouse;
select * from warehouse;
select * from warehouse_branch;
select * from warehouseemployee;


alter table supplier add column phone varchar(32);



update supplier
set phone = '059-2233-123'
where ssn = '808889890';
select * from supplier;

update supplier
set phone = '059-2233-124'
where ssn = '909990991';




