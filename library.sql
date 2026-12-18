create database if not exists Library_Data;
use Library_Data;

CREATE TABLE MEMBER (
member_id INT AUTO_INCREMENT PRIMARY KEY,
first_name VARCHAR(50),
last_name VARCHAR(50),
age INT,
email VARCHAR(50),
phone_number VARCHAR(20),
registration_date DATE
);

CREATE TABLE BOOK (
book_id INT auto_increment PRIMARY KEY,
title VARCHAR(50),
author VARCHAR(50),
genre VARCHAR(50)
); 

CREATE TABLE LOAN (
loan_id INT auto_increment PRIMARY KEY,
book_id INT,
member_id INT,
loan_date DATE,
return_date DATE
);
CREATE TABLE BOOKCOPY (
copy_id INT auto_increment PRIMARY KEY,
book_id INT,
book_condition VARCHAR(50),
status VARCHAR(50),
borrowed_by VARCHAR(50)
);

select *
from member;

describe member;
alter table member add column phone_number VARCHAR(20);
Alter table member add column registration_date DATE;

insert into MEMBER (member_id, first_name, last_name, age, email, phone_number, registration_date) values
('1','Alice','Doe', '19', 'alicedoe@gmail.com', '1234567890', '2024-01-10'),
('2','Victor', 'Garcia', '19', 'victorgarcia@gmail.com', '0123456789', '2024-02-15'),
('3','Lauria', 'Ineza', '20', 'lauriaineza@gmail.com', '2134567890', '2023-03-20'),
('4','Jean', 'Rodriguez', '20', 'jeanrodriguez@gmail.com', '3124567890', '2023-04-25'),
('5','Selena', 'Gomez', '21', 'selenagomez@gmail.com', '4123567890', '2022-05-30'),
('6','Luiz','Fernadez', '22', 'luizfernadezgmail.com', '5123467890', '2022-06-02');
insert into BOOK (book_id, title, author, genre) values
('1', 'Harry Pother and the philosopher','J.K. Rolland','Fantasy'),
('2', '1986', 'George Owell', 'Fiction'),
('3', 'To kill a bird', 'Heather Lee', 'Dystopian'),
('4', 'The Hobbit', 'J.R.R Talick', 'Fantasy'),
('5', 'Clean structure', 'Raoul C. Martin', 'Data Science'),
('6', 'The predjudice', 'James Edward', 'Adventure');
insert into LOAN (loan_id, book_id, member_id, loan_date, return_date ) values 
('101', '1', '1', '2026-01-01', 'NULL'),
('202', '2', '2', '2026-08-20', 'NULL'),
('303', '3', '3', '2026-04-10', '2026-05-01'),
('404', '4', '4', '2026-02-28', 'NULL'),
('505', '5', '5', '2026-07-14', '2026-08-04'),
('606', '6', '6', '2026-11-12', '2026-12-04');

insert into BOOKCOPY (copy_id, book_id, book_condition, status, borrowed_by) values 
('100', '1', 'Good', 'Borrowed', '1'),
('200', '2', 'New', 'Available', 'NULL'),
('300', '3', 'Good', 'Borrowed', '4'),
('400', '4', 'Bad', 'Available', 'NULL'),
('500', '5', 'New', 'Borrowed', '2'),
('600', '6', 'Good', 'Available', 'NULL');


select member_id
from member
where email = 'alicedoe@gmail.com'

from member

delete from member where MEMBER_ID > 6;
alter table member auto_increment = 1;
update member set EMAIL = 'Luizfernandez@gmail.com' where member_id = 6;
alter table member add constraint UQ_MEMBER_EMAIL unique (EMAIL);

show index from member;

select member_id
from member
where email = 'jeanrodriguez@gmail.com'

select * 
from member 
where member_id = '3'

select *
from member
where member_id = '6'

select status
from bookcopy 
where book_id = '2'

select status
from bookcopy 
where book_id = '4'

select member_id 
from member 
where email = 'victorgarcia@gmail.com'

select member_id
from member
where email = 'selenagomez@gmail.com'

select *
from book
where title like 'Harry Pother and the philosopher'

select *
from book 
where title like 'To kill a bird'

select *
from book 
where author like 'Raoul C. Martin'

select *
from book 
where author like 'Heather Lee'

start transaction;
insert into Loan (book_id, member_id, loan_date)
values (3,4, CURDATE());
update bookcopy set status = false where book_id = 3;
commit;

select *
from bookcopy

update bookcopy set status = 'Borrowed' where copy_id = 300;
update bookcopy set status = 'Available' where status not in ('Available', 'Borrowed') and borrowed_by is null;
update bookcopy set status = 'Available' where copy_id = 200;

start transaction;
insert into Loan (book_id, member_id, loan_date)
values (1,5, CURDATE());
update bookcopy 
set status = 'Borrowed', borrowed_by = 5
where copy_id = 1;
commit;
update bookcopy set status = 'Borrowed' where copy_id = 100;

update loan set return_date = curdate() where book_id = 3;
update bookcopy set status = 'Available';

select *
from loan 

update bookcopy
set status = if(borrowed_by is null, 'Available', 'Borrowed');
update loan set return_date = null where loan_id in (1, 2);
update Loan set member_id = 1 where loan_id = 1;
update Loan set member_id = 2 where loan_id = 2;
update loan set return_date = curdate() where loan_id = 2;

select *
from loan
where return_date is null;

select *,
datediff(coalesce(return_date, curdate()), loan_date) as days_borrowed
from loan;

select l.loan_id,
       concat(m.first_name, ' ', m. last_name) as `member`,
       b.title,
       l.loan_date,
       l.return_date
from loan l
Join member m on m.member_id = l.member_id 
join Book b on b.book_id = l.book_id;


select l.loan_id, m.first_name, m.last_name, m.email, m.phone_number,
       b.title, b.author, b.genre, bc.book_condition, bc.status,
       l.loan_date, l.return_date
from loan l
join member m on m.member_id = l.member_id
join book b on b.book_id = l.book_id
join bookcopy bc on bc.book_id = b.book_id;

select *
from book;

select member_id 
from member
where email = 'alicedoe@gmail.com';

select status 
from bookcopy 
where book_id = '2';

select * 
from loan 
where return_date is null;


