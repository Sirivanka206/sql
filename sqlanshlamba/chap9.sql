use ecom
#---------real time scenario--------
#-----------scenario 1 [finding n th number] ---------------
select * from dim_product
select 
subquery.*
from
(
select 
*,
dense_rank() over (partition by category order by unit_price desc) as ranking 
from 
dim_product
) subquery
where ranking =5;

#-------------------scenario 2 [removing Duplicates]---------------
select * from customers
insert into customers 
values
(301,'lamba','cc'),
(101,'sirisha','aa')
#------scenario 2--------------------------[removing duplicates]
select 
subquery.*
from
(
select 
  *,
  row_number() over (partition by id order by id) as dedup
  from customers 
)subquery
where dedup=1

#----scenario3 [lag & lead]----------
select 
*,
lag(temp,2,0) over(order by id asc) as prev_day_temp,
lead(temp,2,0) over(order by id asc)as next_day_temp
from
weather;


