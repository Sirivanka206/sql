#------transformations-----
#------numeric transformations----
select unit_price * 0.90 as discounted_price,
unit_price + 10 as taxed_price,
unit_price/ 10 as fractioned_price,
round(unit_price,1) as rounded_price ,
unit_price * unit_price as multiply_price
from dim_product;

#-----date transformation-----
#---1
select date,
now() as 'current_timestamp' ,
utc_date(),
utc_time(),
utc_timestamp()
from dim_date;

#-----2
select 
date,
year(date),
month(date),
day(date),
weekday(day),
dayname(date),
date(utc_timestamp()),
adddate(date,2),
subdate(date,2),
cast('2025-01-01' as datetime )
from
dim_date

use ecom;

#-------3
select date,
date_format(date,"%W %M %D %Y")
from dim_date

#---------typecasting-------
use ecom;
SELECT 
    customer_key,
    CAST(customer_key AS SIGNED) AS customer_key_int
FROM dim_customer;
#-----string functions------ concatination of string

select * from dim_customer
select 
CONCAT (first_name, ' ',last_name) as full_name
from dim_customer
#------length of the string----
select length(country) as country_size
from dim_customer
#-----upper and lower cases-----
select 
upper(first_name)as lower_name
from dim_customer
#------substring------
select substring(email,1,6)
from dim_customer
#------replace-----
select *, replace (email,'@','%'),
left(country,3),
right(country,3),
reverse(country),
repeat(first_name,2),
concat_ws(' ',first_name,last_name)
from dim_customer



