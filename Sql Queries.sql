select * from online_retail.data;
#Total Revenue
select sum(quantity * unitprice) as total_revenue from online_retail.data;
#Monthly Sales Trend
select Month as month, sum(quantity * unitprice) as revenue 
from online_retail.data 
group by month 
order by month;
#Top 10 Best-Selling Products
select description, sum(quantity) as total_units
from online_retail.data
group by description
order by total_units desc
limit 10;
#Top Revenue Generating Products
select description,
sum(quantity * unitprice) as revenue 
from online_retail.data 
group by description 
order by revenue desc
limit 10;
#Country-wise Sales
select country,
sum(quantity * unitprice) as revenue
from online_retail.data
group by country 
order by revenue desc;
#Top Customers
select customerid, sum(quantity * unitprice) as total_spent 
from online_retail.data
group by customerid
order by total_spent desc;
#Order Frequency per Customer
select customerid, count(distinct invoiceno) as total_orders
from online_retail.data
group by customerid
order by total_orders desc;
select AVG(order_total) as average_order_value
from ( select invoiceno, sum(quantity * unitprice) as order_total
from online_retail.data 
group by invoiceno) t;
#Monthly Unique Customers
select month as month, 
count(distinct customerid) as active_customers 
from online_retail.data
group by month
order by month;
#Return/Negative Sales Check
select * from online_retail.data
where quantity < 0 or unitprice < 0;

