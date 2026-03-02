#-------subqueries---------
select avg(unit_price)  from dim_product;
select * from dim_product where unit_price >(select avg(unit_price)  from dim_product)
#-----2)
select * from 
(
select * from dim_product where unit_price >(select avg(unit_price)  from dim_product)
) as subquery_table
where product_name='huge change'

