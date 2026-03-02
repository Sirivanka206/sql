show tables;
use ecom;
select * from dim_customer;
#------patterns-----
select * from dim_customer
where first_name like 'T__f%y'
#---pattern-----

select * from dim_customer
where first_name like 'T%'
#-----sorting-----
select * from dim_product order by unit_price desc
#------
select * from dim_product order by unit_price asc

#-------if we need top threee-----
select * from dim_product order by unit_price desc limit 3;
#-------alias-----
select product_key,
product_id,
product_name as names
from
dim_product
#----groupping-----
select category,
avg(unit_price) as avg_price,
sum(unit_price) as total_price
from dim_product
group by 
category
#----
select category,
avg(unit_price) as avg_price,
sum(unit_price) as total_price
from
dim_product
group by 
category
having avg_price >500;