create database orders;
use orders;

create table order_details(
  order_id varchar(20),
  product varchar(20),
  product_qty float,
  unit_price float,
  total_price float
);

create table order_backup(
  order_id varchar(20),
  product varchar(20),
  total_price float,
  trigger_type varchar(15)
);

desc order_backup;

# AFTER INSERT trigger
delimiter $$
create trigger ins_trigger
after insert on order_details
for each row
begin
   insert into order_backup values (new.order_id, new.product, new.total_price, 'Insert');
end $$
delimiter ;

insert into order_details values ('17','Laser',3,100,300);
select * from order_details;
select * from order_backup;

-- AFTER UPDATE trigger
delimiter $$
create trigger upd_trigger
after update on order_details
for each row
begin
  insert into order_backup values (new.order_id, new.product, new.total_price, 'Update');
end $$
delimiter ;

set sql_safe_updates = 0;

update order_details set product = 'Laser Printer' where total_price = 300;
select * from order_details where total_price = 300;
select * from order_backup;