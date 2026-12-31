SELECT * FROM xyz.sales_data;
select region,sum(total_sales)as sales
from xyz.sales_data
group by region
order by sales desc;
select Product_Name,
sum(total_sales)as sales,
count(total_sales)as count_sales
from xyz.sales_data
group by Product_Name
order by sales desc;
select region,Product_Name,
sum(total_sales)as sales
from xyz.sales_data
group by region,Product_Name
order by region,sales desc;
select region,
sum(total_sales)as sales
from xyz.sales_data
where region = 'north'
group by region;
select region,
sum(total_sales)as sales
from xyz.sales_data
where total_sales >5000
group by region;

select region,
sum(total_sales)as sales
from xyz.sales_data
where total_sales>10000
group by region
having sum(total_sales) >500000
order by sales desc;
select product_name,
sum(total_sales)as sales
from xyz.sales_data
where total_sales>10000
group by product_name
having sum(total_sales) >500000
order by sales desc;
select Product_Category,
sum(total_sales)as sales
from xyz.sales_data
where total_sales>10000
group by Product_Category
having sum(total_sales) >500000
order by sales desc;
select region,
count(*)as total_orders
from xyz.sales_data
group by region
having count(*) >100
order by total_orders desc;
select * from xyz.sales_data;
select Product_Category,
avg(total_sales)as sales
from xyz.sales_data
group by Product_Category
having avg(total_sales) >10000
order by sales desc;
select region,
avg(total_sales)as sales
from xyz.sales_data
group by region
having avg(total_sales)>10000
## having avg(total_sales) < 500
order by sales desc;
SELECT * FROM xyz.sales_data;
select Product_Category,region, sum(total_sales)as sales, 
count(Order_ID) as total_orders,
min(total_sales) as min_sales,
max(total_sales)as max_sales
from xyz.sales_data
group by Product_Category , region
having sales >1000
order by Product_Category desc;
select  avg
select*
from xyz.sales_data
where total_sales > (
select avg(total_sales)as avg_sales
from xyz.sales_data
);
select Order_ID,region,Total_Sales
from xyz.sales_data
where total_sales > (
select avg(total_sales)as avg_sales
from xyz.sales_data
)
order by Total_Sales;

select Order_ID,region
from xyz.sales_data
where region in ('North','West')
order by region;
select Order_Id, sum(total_sales) as sales
from xyz.sales_data
where total_sales > 10000
group by Order_Id;
select Order_Id, sum(total_sales) as sales
from xyz.sales_data
where total_sales > 10000
group by Order_Id;

## SUBQUERY
select *
from (
select Order_Id, sum(total_sales) as sales
from xyz.sales_data
group by Order_Id
) as s
where sales> 10000;

## CTE
 ## customers jinki tatal sales > 50000
with cust_sales as(
select
Customer_Name, sum(total_sales)as sales 
from xyz.sales_data
group by Customer_Name
)
select*
from cust_sales
where sales>1000;
## region jinki tatal sales > 50000
with region_sales as(
select
region , sum(total_sales)as sales 
from xyz.sales_data
group by region
)
select*
from region_sales
where sales>50000
order by sales desc;
select* from xyz.sales_data;
with sum as (
select Customer_Name,sum(total_sales)as sales
from xyz.sales_data
group by Customer_Name
),
avg_s as(
select avg(sales)as avg_sales
from sum
 )
 select sum.Customer_Name,sum.sales
 from sum
 cross join avg_s
 where sum.sales> avg_s.avg_sales
 order by sum.sales desc;
