--Creating cutomers Table--
create Table customers(
customer_id VARCHAR(20) PRIMARY KEY,
customer_name VARCHAR(50),
age INT,
segment VARCHAR(50),
city VARCHAR(50)
);

--Creating products Table--
CREATE TABLE products (
    product_id VARCHAR(20) PRIMARY KEY,
    product_name VARCHAR(150),
    category VARCHAR(100),
    cost NUMERIC(10,2),
    price NUMERIC(10,2)
);

--Creating orders Table--
CREATE TABLE orders (
    order_id VARCHAR(20) PRIMARY KEY,
    customer_id VARCHAR(20),
    order_date DATE,

    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id)
);

--Creating order_items Table--
CREATE TABLE order_items (

    order_id VARCHAR(20),

    product_id VARCHAR(20),

    quantity INT,

    discount NUMERIC(5,2),

    sales NUMERIC(12,2),

    profit NUMERIC(12,2)

);

--Creating payements Table--
CREATE TABLE payments (

    payment_id VARCHAR(20),

    order_id VARCHAR(20),

    payment_method VARCHAR(30)

);

--Creating shipping Table--
CREATE TABLE shipping (

    order_id VARCHAR(20),

    ship_mode VARCHAR(30),

    delivery_days INT

);

--Creating returns Table--
CREATE TABLE returns (

    order_id VARCHAR(20),

    returned VARCHAR(10),

    reason VARCHAR(100)

);

--Select COUNT (*) from customers;
Select * from customers;

Select * from products;
select * from orders;
select * from order_items;
select * from payments;
select * from shipping;
select * from returns;

--TOP SELLING PRODUCTS--
select p.product_name,SUM(oi.sales) as total_sales from order_items oi
join products p
ON oi.product_id=p.product_id
group by p.product_name
order by total_sales DESC;

--CUSTOMER WISE SALES--

select c.customer_name,SUM(oi.sales) as total_sales from customers c
join orders o
ON c.customer_id=o.customer_id
join order_items oi
ON o.order_id = oi.order_id
group by c.customer_name
order by total_sales DESC;

--Payment Method--
select payment_method,COUNT (*) from payments
group by payment_method

--shipping details--
select ship_mode,count (*) from shipping 
group by ship_mode

--returns details--
select reason,COUNT (*) from returns
group by reason

select * from returns
where returned='Yes'