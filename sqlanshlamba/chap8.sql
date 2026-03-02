#-----CTEs [common table expressions]-------
with cte_table as 
(
select * from dim_product where unit_price >(select avg(unit_price) from dim_product)
)
select * from cte_table
where product_name = 'figuremethod';