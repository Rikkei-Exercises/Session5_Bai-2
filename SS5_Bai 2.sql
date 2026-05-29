create schema bt2;

create table bt2.products(
                             product_id serial primary key ,
                             product_name varchar(30) not null,
                             category varchar(20) not null
);

create table bt2.orders(
                       order_id serial ,
                       product_id int,
                       foreign key (product_id) references bt2.products(product_id),
                       quantity int not null check ( quantity > 0 ),
                       total_price int
);

INSERT INTO bt2.products (product_id, product_name, category)
VALUES
    (1, 'Laptop Dell', 'Electronics'),
    (2, 'IPhone 15', 'Electronics'),
    (3, 'Bàn học gỗ', 'Furniture'),
    (4, 'Ghế xoay', 'Furniture');


INSERT INTO bt2.orders (order_id, product_id, quantity, total_price)
VALUES
    (101, 1, 2, 2200),
    (102, 2, 3, 3300),
    (103, 3, 5, 2500),
    (104, 4, 4, 1600),
    (105, 1, 1, 1100);

-- Viết truy vấn con để tìm sản phẩm có doanh thu cao nhất trong bảng orders

select p.product_name,  sum(o.total_price) total_revenue
from bt2.products p
         join bt2.orders o
              on p.product_id = o.product_id
group by product_name
having sum(o.total_price) =
       (select max(total_revenue)
        from (
                 select p.product_name,  sum(o.total_price) total_revenue
                 from bt2.products p
                          join bt2.orders o
                               on p.product_id = o.product_id
                 group by product_name
             ) t);

 -- Viết truy vấn hiển thị tổng doanh thu theo từng nhóm
select p.category, sum(o.total_price) total_revenue
from bt2.products p
join bt2.orders o
on p.product_id = o.product_id
group by p.category