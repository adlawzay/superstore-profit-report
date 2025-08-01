select *
from store_data;

-- checking the top 5 product bought --

select product_Name, sum(Profit) as Total_Profit
from store_data
group by Product_Name
order by Total_Profit desc
limit 5;

select *
from store_data
where Product_Name = 'Canon imageCLASS 2200 Advanced Copier';

-- Bottom 5 Product bought --

select product_Name, sum(Profit) as Total_Profit
from store_data
group by Product_Name
order by Total_Profit
limit 5;

-- profit and sales made in each region --

select Region, round(sum(Profit),2) as Total_Profit, round(sum(sales),2) as Total_Sales
from store_data
group by Region;

-- checking most profitable product in each region --

with top_products as (
    select 
        Region,
        Product_Name,
        sum(Profit) as Total_Profit,
        row_number() over (partition by Region order by SUM(Profit) desc) as rn
    from store_data
    group by Region, Product_Name
)
select Region, Product_Name, Total_Profit
from top_products
where rn = 1;

-- least profitable product in each region--
with bottom_products as (
   select 
        Region,
        Product_Name,
        sum(Profit) as Total_Profit,
        row_number() over (partition by Region order by SUM(Profit) desc) as rn
    from store_data
    group by Region, Product_Name
)
select Region, Product_Name, Total_Profit
from bottom_products
WHERE rn = 1;

select Category, sum(Profit) profit
from store_data
group by Category
order by profit desc;

-- Since Technology is the most Profitable category, which of its sub-categories generate the most profit--

select `Sub-Category`, sum(Profit) Total_Profit
from store_data
where Category = 'Technology'
group by `Sub-Category`
order by Total_Profit desc;

-- Now, to check which state brings in the most profit --

select State, sum(Profit) as Total_Profit
from store_data
group by State
order by Total_Profit desc
limit 5;

-- Now, the least --

select State, sum(Profit) as Total_Profit
from store_data
group by State
order by Total_Profit
limit 5;

-- effect of discount on Profit--

select round(Discount, 2) AS DiscountRate, 
       round(AVG(Profit), 2) AS AvgProfit
from store_data
group by DiscountRate
order by DiscountRate;

-- Monthly profit and sales trend --
select date_format(Order_Date, '%Y-%M') as Month, round(sum(Sales),2) Monthly_sale, round(sum(Profit),2) Monthly_profit
from store_data
group by Month
order by Month;

-- what ship mode is used the most --
select Ship_Mode, count(*) Total
from store_data
group by Ship_Mode
order by Total;

-- yearly profit growth? --
select year(Order_Date) Year, round(sum(Profit),2) Total_Profit
from store_data
group by year
order by Year;