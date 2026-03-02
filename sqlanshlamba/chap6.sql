#--------------windows function-------------
use ecom;
select * from dim_product
#---------------running total-------------
select
*,
sum(unit_price) over (order by unit_price)
from dim_product
#----2)
select *,
sum(unit_price) over (order by launch_date rows between unbounded preceding and unbounded following )
from 
dim_product;
#---ranking-----
select  
unit_price ,
category,
row_number() over( partition by category order by unit_price) as 'row_number',
rank() over(partition by category order by unit_price) as 'rank' ,
dense_rank() over(partition by category order by unit_price ) as 'dense_rank'
from 
dim_product


