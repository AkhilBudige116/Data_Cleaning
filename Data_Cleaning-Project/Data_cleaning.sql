-- Data cleaning commands.......

use d8r;

select * from ecommerce;

desc ecommerce;

rename table ecommerce_dirty_data to ecommerce_clean;

alter table ecommerce_clean rename to ecommerce; 

begin;
set sql_safe_updates = 0;
update ecommerce set firstname = concat(upper(left(firstname,1)),lower(substring(firstname,2)));
commit;
update ecommerce set lastname = concat(upper(left(lastname,1)),lower(substring(lastname,2)));

commit;

select count(email) from ecommerce where email is null or email = '';

select count(order_id) from ecommerce where order_id is null ;

begin;
update ecommerce set email = lower(concat(firstname,'.',lastname,'@gamil.com')) 
where email is null or email = '';
commit;

select count(email) from ecommerce where email is null or email = '';

select count(product) from ecommerce where product is null or product='';

select count(quantity) from ecommerce where quantity is null;

select * from  ecommerce;
begin;
select distinct product from ecommerce;
begin;
update ecommerce set price =( 
case
when product ='camera' then 50000
when product ='mouse' then 250
when product ='keyboard' then 500
when product ='mobile' then 25000
when product ='charger' then 1000
when product ='tablet' then 20000
when product ='headphones' then 5000
when product ='laptop' then 60000
end)
where  price is null or price = '';

commit;
rollback;

select count(price) from ecommerce where price is null or price = '';

alter table ecommerce modify price int;
desc ecommerce;

select * from ecommerce;

select count(city) from ecommerce where city is null or city = '';

select distinct  city from ecommerce;

select count(state) from ecommerce where state is null or state = '';

select distinct state from ecommerce;

begin;
update ecommerce set city = (
case 
when state = 'TS' then 'Hyderabad'
when state = 'TN' then 'Chennai'
when state = 'MH' then 'Mumbai'
when state = 'KA' then 'Bangalore'
when state = 'DL' then 'Delhi'
when state = 'WB' then 'Kolkata'
when state = 'GJ' then 'Ahmedabad'
when state = 'MHH' then 'Pune'
end);
commit;
rollback;

select count(pincode) from ecommerce where pincode is null or pincode = '';

update ecommerce set pincode = (
case 
when state = 'TS' then 500001
when state = 'TN' then 600001
when state = 'MH' then 400001
when state = 'KA' then 560001
when state = 'DL' then 110001
when state = 'WB' then 700001
when state = 'GJ' then 380001
end);

select * from ecommerce;

alter table ecommerce modify column order_date date;
begin;
select  date_format(order_date, '%Y-%m-%d') from ecommerce;

select count(order_date) from ecommerce where order_date is null or order_date = '';

desc ecommerce;

select distinct payment_method from ecommerce;

begin;
update  ecommerce set payment_method = 'COD' where payment_method is null or payment_method = '';
commit;

begin;
update ecommerce set payment_method = 'Net Banking' where payment_method='netbanking';

update ecommerce set payment_method = 'Credit Card' where payment_method='credit card';

update ecommerce set payment_method = 'UPI' where payment_method='upi';
commit;
select * from ecommerce;

select count(status) from ecommerce where status is null or status = '';

select distinct status from ecommerce;


update ecommerce set order_date=date_format(str_to_date(order_date,'%d-%m-%Y'),'%Y-%m-%d');

select * from ecommerce;

begin;

select * from ecommerce;

desc ecommerce;

alter table ecommerce modify column order_date date;







