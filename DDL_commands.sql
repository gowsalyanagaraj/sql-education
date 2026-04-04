/* create a new table called persons
with columns: id, person_name, birth_date, and phone */
create table persons(
	id int not null,
	person_name varchar(50) not null,
	birth_date date,
	phone varchar(15) not null,
	constraint pk_persons primary key(id)
);

-- add a new column called email to the persons table
alter table persons
add email varchar(100) not null;

-- remove the column phone from the persons table
alter table persons
drop column phone;

-- delete the table persons from the database
drop table persons;

