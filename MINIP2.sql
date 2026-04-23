create database bookstore;
use bookstore;

create table category(
	cateId int auto_increment primary key,
    cateName varchar(100) not null,
    cateDes varchar(255)
);

create table book(
	bookId int auto_increment primary key,
    title varchar(150) not null,
    status int default 1,
    publishDate date,
    price decimal(15,2),
    cateId int not null,
    foreign key(cateId) references category(cateId)
);

create table bookOrder(
	orderId int auto_increment primary key,
    cusName varchar(100) not null,
    bookId int not null,
    foreign key(bookId) references book(bookId) on delete cascade,
    orderDate date default (current_date()),
    deliveryDate date
);

alter table book 
add column authorName varchar(100) not null;

alter table bookOrder
change cusName cusName varchar(200);

insert into category(cateName, cateDes)
values
	('IT & TECH', 'Sách lập trình'),
	('Business', 'Sách kinh doanh'),
	('Novel', 'Tiểu thuyết');
    
insert into book(title, statusBook, publishDate, price, cateId, authorName)
values
	('Clean Code', 1, '2020-05-10', 500000, 1, 'Robert C. Martin'),
    ('Đắc Nhân Tâm', 0, '2018-08-20', 150000, 2, 'Dale Carnegie'),
	('JavaScript Nâng cao', 1, '2023-01-15', 350000,  'Kyle Simpson'),
	('Nhà Giả Kim', 0, '2015-11-25', 120000, 3, 'Paulo Coelho');
    
insert into bookOrder(orderId, cusName, bookId, orderDate, deliveryDate)
values
	(101, 'Nguyen Hai Nam', 1, '2025-01-10', '2025-01-15'),
	(102, 'Tran Bao Ngoc', 3, '2025-02-05', '2025-02-10'),
	(103, 'Le Hoang Yen', 4, '2025-03-12', NULL);

update book
set price = price + 50000
where cateId = 1;

update book
set deliveryDate = '2025-12-31'
where deliveryDate is null;

delete from bookOrder
where orderDate < '2025-02-01';
    
    
    