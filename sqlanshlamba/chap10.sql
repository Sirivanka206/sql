#-------views--------------
create view dedup_view as
select 
subquery.*
from
(
select *,
row_number() over (partition by id order by id) as dedup
from
customers
)subquery
where
dedup=1;

#-------------store procedure--------------

DROP PROCEDURE IF EXISTS first_procedure;

DELIMITER //

CREATE PROCEDURE first_procedure(
    IN p_id INT,
    IN p_name CHAR(100),
    IN email CHAR(100)
)
BEGIN 
    INSERT INTO customers (id, name, email)
    VALUES (p_id, p_name, email);
END //

DELIMITER ;