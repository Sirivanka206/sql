#----conditional statements----
use ecom;
select *,
case
 when unit_price <=100 then 'useful'
 when unit_price <=200 then 'normal'
 when unit_price >200 then 'expensive'
 else 'not worth'
 end
 from 
 dim_product
 #-----2) multiple conditions
 SELECT *,
    CASE 
        WHEN unit_price <= 100 AND category = 'clothing' THEN 'affordable'
        WHEN unit_price <= 200 AND category = 'clothing' THEN 'normal'
        WHEN unit_price > 200 AND category = 'clothing' THEN 'expensive (but you\'re rich!)'
        ELSE CONCAT('not for ', category)
    END AS price_category
FROM dim_product;


