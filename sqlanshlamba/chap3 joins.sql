#------joins------
create table orders
(
o_id int,
cust_id int,
price int
)
insert into orders
values 
(1,101,1000),
(2,102,1010),
(3,501,1020);
create table customers
( 
id int,
name varchar(100),
email varchar(100)
);
insert into customers
values
(101,'love','aa'),
(102,'ansh','bb'),
(103,'lamba','cc')


#----inner join-------
select * from
orders o
inner join
customers c
on o.cust_id = c.id

#-------left join-----

# what ever we are writing under from table name that is our first table
select * from orders o 
left join customers c
on o.cust_id=c.id;

#-------right join-------
select * from orders o 
right join customers c 
on o.cust_id=c.id
#------full join------
# if we write join it default work as full jjoin
# mysql will not support full join
#for this we can use unions to combine tables
select * from orders o 
left join customers c 
on o.cust_id=c.id
union
select * from orders o 
right join customers c 
on o.cust_id=c.id