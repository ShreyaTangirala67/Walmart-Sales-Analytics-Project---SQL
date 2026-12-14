-- 1. Monthly Revenue trend
-- monthly sales, revenue and tax collected

-- 2021-01-02 --> 2021-01-01. as it belongs to the same month to format to monthly just to make sure in a month everything remains same to agregate them to same month
-- 2021-01-04 --> 2021-01-01. so for that we can use date_format( col_name, '%Y-%m-01)
-- 2021-01-21 --> 2021-01-01
select date_format(date, '%Y-%m-01') as sales_month,
sum(total) as monthly_total_revenue, 
sum(tax_5) as monthly_tax_collected 
from transactions 
group by date_format(date, '%Y-%m-01') ;

-- 2.Arrange the product line by revenue
-- product line --> associated revenue with this product line --> transactions item table --> quantity * price = revenue
select p.product_line, sum(ti.quantity * ti.unit_price) as revenue
from transaction_items ti 
inner join products p
on ti.product_id = p.product_id
group by p.product_line
order by sum(ti.quantity * ti.unit_price) desc;

-- 3. Payment method popularity
select count(transaction_id) as popularity, payment
from transactions
group by transaction_id
order by popularity desc;

-- 4. Best performing branches
select s.branch, s.city, 
count(distinct t.invoice_id) as invoices, 
sum(t.total) as revenue, avg(t.rating) as avg_rating
from transactions t join stores s on s.store_id = t.store_id 
group by s.branch, s.city order by revenue desc;

-- 5. Hourly sales pattern
select hour(time) as sale_hour, count(*) as transactions,
sum(total) as revenue from transactions
group by sale_hour order by sale_hour;
