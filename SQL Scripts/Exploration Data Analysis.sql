use ECommerceSales
--Exploratory Data Analysis

-- Overall Business Kpi
select 
    COUNT(Distinct(Order_ID)) as Total_Order,
    Count(Distinct(Customer_ID)) as Total_Customers,
    COUNT(Distinct(Product_ID)) as Total_Products,
    sum(Quantity) as Total_Quantity_Sold ,
    floor(SUM(Total_Amount)) as Total_Revenue ,
    Floor(AVG(Total_Amount)) as Average_Order_Value , 
    floor(AVG(Unit_Price)) as Average_Product_Price ,
    floor(AVG(Rating)) as Average_Customer_Rating 
    from Cleaned_Sales_Data


-- Order Status Analysis
select Order_status ,Count(*) as Total_Orders , SUM(Total_Amount) as Total_Amount,
    CAST(COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM Cleaned_Sales_Data) AS DECIMAL(10,2)) AS Order_Percentage
from Cleaned_Sales_Data
group by Order_status 
order by Total_Orders


-- Analyse Overall Sales Performance
select 
    SUM(Quantity) as Total_Quantity ,
    floor(sum(Order_Value)) as Gross_Order_Value ,
    floor(SUM(Coupon_Discount)) as Total_Discount ,
    floor(SUM(Shipping_Cost)) as Total_Shipping_Cost ,
    floor(sum(Total_Amount)) as Total_Net_sales ,
    floor(AVG(Total_Amount)) as Average_Order_value
    from Cleaned_Sales_Data


-- Sales & Revenue Analysis
--Monthly sales Analysis
select
    YEAR(Order_Date) as Sales_Year,
    MONTH(Order_Date) as Sales_Month,
    DATENAME(MONTH, Order_Date) as Month_Name,

    Count(Distinct Order_ID) as Total_Orders,
    SUM(Quantity) as Total_Quantity_Sold,
    SUM(Total_Amount) as Monthly_Revenue,

    CAST(AVG(Total_Amount) as DECIMAL(18,2)) as Average_Order_Value
FROM dbo.Cleaned_Sales_Data
GROUP BY
    YEAR(Order_Date),
    MONTH(Order_Date),
    DATENAME(MONTH, Order_Date)
ORDER BY
    Sales_Year,
    Sales_Month


--Yearly Sales Analysis
select
    YEAR(Order_Date) as Sales_Year,
    Count(distinct(Order_ID)) as Total_Orders,
    SUM(Quantity) as Total_Quantity ,
    SUM(Total_Amount) as Total_Revenue,
    CAST(Avg(Total_Amount) as DECIMAL(18,2)) as Average_Order_Value
from Cleaned_Sales_Data
Group by YEAR(Order_Date)
order by Sales_Year


--Top 10 Products by Revenue
select Top 10 Product_ID, SUM(Quantity) as Total_Qty_Sold,
    COUNT(Distinct(Order_ID)) as Total_Orders,
    SUM(Total_Amount) as Total_Revenue
from Cleaned_Sales_Data
group by Product_ID
order by Total_Revenue desc

