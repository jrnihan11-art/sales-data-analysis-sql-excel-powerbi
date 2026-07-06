use sales_project;

#select category, round(sum(price * quantity)) as revenue_by_category from sales_data group by category;

#select city, round(sum(price * quantity)) as revenue_by_city from sales_data group by city;

#select city,revenue_by_city,top_rank from 
#(select city, revenue_by_city,row_number() over (order by revenue_by_city desc) as top_rank from
 #(select city, round(sum(price * quantity)) as revenue_by_city from sales_data group by city) as ranked_sales) as rnk where top_rank < 11;
 
# select customer_id, customer_name, count(*) as no_of_orders from sales_data group by customer_id, customer_name having count(*) > 5;

#select customer_id, customer_name,no_of_orders, top_10 from
#(select customer_id, customer_name,no_of_orders, row_number() over (order by no_of_orders desc) as top_10 from
#(select customer_id, customer_name, count(*) as no_of_orders from sales_data group by customer_id, customer_name) as cust_ord) as top_rank where top_10 <11 ;

# Year-over-Year Growth Rate (2023 vs 2024)
#with revenue_2023 as(
#select round(sum(price * quantity),2) as rev from sales_data where substr(order_date,-4) = 2023),
#revenue_2024 as(
#select round(sum(price * quantity),2) as rev from sales_data where substr(order_date,-4) = 2024)
#select round(((r24.rev - r23.rev) / r23.rev) * 100,2 ) as 'Revenue by %' from revenue_2023 r23 cross join revenue_2024 r24;

#with city_rev_23 as (select city, round(sum(price * quantity),2) as city_rev from sales_data where substr(order_date,-4) = 2023 group by city),
#city_rev_24 as (select city,round(sum(price * quantity),2) as city_rev from sales_data where substr(order_date,-4) = 2024 group by city)
#select cr23.city, round(((cr24.city_rev - cr23.city_rev)/cr23.city_rev) * 100,2) as 'revenue by %' from city_rev_23 cr23 join city_rev_24 cr24 on cr23.city = cr24.city;

#with cat_rev_23 as (select category, round(sum(price * quantity),2) as cat_rev from sales_data where substr(order_date,-4) = 2023 group by category),
#cat_rev_24 as (select category,round(sum(price * quantity),2) as cat_rev from sales_data where substr(order_date,-4) = 2024 group by category)
#select cr23.category, round(((cr24.cat_rev - cr23.cat_rev)/cr23.cat_rev) * 100,2) as 'revenue by %' from cat_rev_23 cr23 join cat_rev_24 cr24 on cr23.category = cr24.category;

#with avg_value as ( select count(*) as no_of_ord, round(sum(price * quantity),2) as tot_rev from sales_data)
#select no_of_ord, tot_rev, round(tot_rev / no_of_ord,2) as avg_ord_value from avg_value;

#with city_avg as ( select city,count(*) as no_of_ord, round(sum(price * quantity),2) as tot_city_rev from sales_data group by city)
#select city,no_of_ord, round(tot_city_rev/no_of_ord,2) as avg_city_ord from city_avg;

#with cat_avg as ( select category,count(*) as no_of_ord, round(sum(price * quantity),2) as tot_cat_rev from sales_data group by category)
#select category,no_of_ord, round(tot_cat_rev/no_of_ord,2) as avg_cat_ord from cat_avg;

#with cust_avg as ( select customer_id,customer_name,count(*) as no_of_ord, round(sum(price * quantity),2) as tot_cust_rev from sales_data group by customer_id,customer_name)
#select customer_id,customer_name,no_of_ord, round(tot_cust_rev/no_of_ord,2) as avg_cust_ord from cust_avg limit 10;  