use mini_mart;
-- 1
select sum(od.total_price) as tong_doanh_thu
from order_details od 
join orders o on o.order_id = od.order_id
where o.`status` = 'completed';
-- 2
select category as ten_danh_muc,count(*) as so_luong_sp, avg(price) as gia_trung_binh
from products 
group by category;
-- 3
select c.full_name as ten_khach_hang, sum(od.total_price) as tong_tien
from customers c
join orders o on c.customer_id = o.customer_id
join order_details od on o.order_id = od.order_id
where o.`status` = 'completed'
group by c.customer_id, c.full_name
having tong_tien > 500000;
-- 4
select *from products 
where price > (select avg(price) from products);