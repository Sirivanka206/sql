#------ DML COMMAND -------
#-----INSERT---DELETE---UPDATE------
#----UPDATE COMMAND----
use ecom;
SELECT * FROM CUSTOMERS
#----UPDATE COMMAND----
update customers 
set name='sam'
where email='aa';
#------delete command-----
delete from customers
where email='bb'
#---------insert command----
insert into customers
values
(107,'siri','dd');
select * from customers;
