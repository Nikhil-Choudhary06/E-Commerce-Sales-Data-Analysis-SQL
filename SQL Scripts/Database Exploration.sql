Create database ECommerce_Sales
use ECommerce_Sales

select * from sales

select Count(*) as Total_Records from sales

select TOP 10 * from sales

--Count Total Records , missing_Coupon_Code , Missing_Rating & Missing_Review_Text
select count(*) as Total_Records ,
	sum(case when Coupon_Code is NULL or Ltrim(Rtrim(Coupon_Code)) = ' ' Then 1 else 0 End) as Missing_Coupon_Code,
	sum(case when Rating is NULL or Ltrim(Rtrim(Rating)) = ' ' Then 1 else 0 End) as Missing_Rating,
	sum(case when Review_Text is NULL or Ltrim(Rtrim(Review_Text)) = ' ' Then 1 else 0 End) as Missing_Review_Text
from sales

--Find Total Amount which shows Negative values
SELECT * FROM sales
WHERE TRY_CONVERT(DECIMAL(18,2), Total_Amount) < 0

SELECT
    Order_ID,
    Order_Value,
    Coupon_Discount,
    Floor(Total_Amount) as Total_Amount
FROM sales
WHERE TRY_CONVERT(DECIMAL(18,2), Coupon_Discount) > TRY_CONVERT(DECIMAL(18,2), Order_Value)
order by Order_ID

--Payment Method
select Payment_Mode , COUNT(*) as Total_Order from sales
group by Payment_Mode 
order by Total_Order desc

--Order Status
select Order_Status , COUNT(*) as Total_Order from sales
group by Order_Status
order by Total_Order desc

--Customer Age Group
select Customer_Age_Group , COUNT(*) as Total_Orders from sales
Group by Customer_Age_Group
order by Total_Orders desc
