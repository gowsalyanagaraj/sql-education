-- insert new customers
insert into customers
values
	(6, 'Anna', 'USA', null),
	(7, 'Sam', null, 100);

select * from customers;

-- insert specific columns
insert into customers(id, first_name)
values (10, 'Sara');

select * from customers;

-- copy data from customers table into persons
select * from customers;

create table persons(
	id int not null,
	person_name varchar(50) not null,
	birth_date date,
	phone varchar(15) not null,
	constraint pk_persons primary key(id)
);

insert into persons(id, person_name, birth_date, phone)
select id, first_name, null, 'Unknown' from customers;

select * from persons;

-- change the score of customer 6 to 0
select * from customers;

update customers
set score = 0
where id = 6;

-- change the score of customer with id 10 to 0 and update the country to UK
update customers
set score = 0, country = 'UK'
where id = 10;

select * from customers;

-- update all customers with a Null score by setting their score to 0
update customers
set score = 0
where score is null;

-- delete all customers with id greater than 5
delete from customers
where id > 5;

select * from customers;

-- delete all the data from the persons table
delete from persons;

truncate table persons;