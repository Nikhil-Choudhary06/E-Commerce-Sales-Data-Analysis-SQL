use ECommerce_Sales

--Convert Values into Decimals
SELECT
    Order_ID,
    TRY_CONVERT(Decimal(18,2),Order_Value) as Order_Value,
    TRY_CONVERT(Decimal(18,2), Coupon_Discount) as Coupon_Discount,
    TRY_CONVERT(Decimal(18,2), Shipping_Cost) as Shipping_Cost,
    TRY_CONVERT(Decimal(18,2),Total_Amount) as Total_Amount,
    TRY_CONVERT(Decimal(18,2), Order_Value - Coupon_Discount + Shipping_Cost ) as Expected_Total
FROM sales
WHERE
    ABS(TRY_CONVERT(DECIMAL(18,2),Total_Amount)
        - (TRY_CONVERT(DECIMAL(18,2), Order_Value)
          - TRY_CONVERT(DECIMAL(18,2), Coupon_Discount)
            + TRY_CONVERT(DECIMAL(18,2), Shipping_Cost))) > 0.01

--Check Invalid Values in a Column
SELECT
    SUM(CASE WHEN TRY_CONVERT(INT, Quantity) IS NULL THEN 1 ELSE 0 END) AS Invalid_Quantity,
    SUM(CASE WHEN TRY_CONVERT(DECIMAL(18,2), Unit_Price) IS NULL THEN 1 ELSE 0 END) AS Invalid_Unit_Price,
    SUM(CASE WHEN TRY_CONVERT(DECIMAL(18,2), Order_Value) IS NULL THEN 1 ELSE 0 END) AS Invalid_Order_Value,
    SUM(CASE WHEN TRY_CONVERT(DECIMAL(18,2), Total_Amount) IS NULL THEN 1 ELSE 0 END) AS Invalid_Total_Amount,
    SUM(CASE WHEN TRY_CONVERT(INT, Customer_Age) IS NULL THEN 1 ELSE 0 END) AS Invalid_Customer_Age
FROM sales


use ECommerce_Sales
--Data Tranformation 
create Table dbo.Cleaned_Sales_Data
(
Order_ID Varchar(30),
Customer_ID varchar(30),
Product_ID varchar(30),

Order_Date Date,
Order_Time Time(0),
Delivery_Date Date,

Quantity int,
Unit_Price Decimal(18,2),
Order_Value Decimal(18,2),
Shipping_Cost Decimal(18,2),

Coupon_Code Varchar(20),
Coupon_Discount Decimal(18,2),
Total_Amount Decimal(18,2),

Payment_Mode Varchar(50),
Order_status Varchar(15),

Rating Decimal(18,2),
Review_Text NVarchar(100),

City Nvarchar(100),
State Nvarchar(100),

Customer_Age Int,
Customer_Age_Group Varchar(30),

 Is_Negative_Total_Amount BIT,
    Is_Discount_Exceeds_Order_Value BIT,
    Is_Financial_Mismatch BIT,
    Is_Invalid_Date BIT,
    Is_Invalid_Numeric BIT
)

alter Table dbo.sales
alter column Payment_Mode Varchar(50)

select * from Cleaned_Sales_Data


INSERT INTO dbo.Cleaned_Sales_Data
(
    Order_ID, Customer_ID, Product_ID,
    Order_Date, Order_Time, Delivery_Date,
    Quantity, Unit_Price, Order_Value, Shipping_Cost,
    Coupon_Code, Coupon_Discount, Total_Amount,
    Payment_Mode, Order_Status, Rating, Review_Text,
    City, State, Customer_Age, Customer_Age_Group,
    Is_Negative_Total_Amount,
    Is_Discount_Exceeds_Order_Value,
    Is_Financial_Mismatch,
    Is_Invalid_Date,
    Is_Invalid_Numeric
)

SELECT
    NULLIF(TRIM(r.Order_ID), ''),
    NULLIF(TRIM(r.Customer_ID), ''),
    NULLIF(TRIM(r.Product_ID), ''),

    d.Order_Date,
    t.Order_Time,
    d.Delivery_Date,

    n.Quantity,
    n.Unit_Price,
    n.Order_Value,
    n.Shipping_Cost,

    NULLIF(TRIM(r.Coupon_Code), ''),
    n.Coupon_Discount,
    n.Total_Amount,

    LEFT(NULLIF(TRIM(r.Payment_Mode), ''),10),
    NULLIF(TRIM(r.Order_Status), ''),

    n.Rating,
    NULLIF(TRIM(r.Review_Text), ''),

    NULLIF(TRIM(r.City), ''),
    NULLIF(TRIM(r.State), ''),

    n.Customer_Age,
    NULLIF(TRIM(r.Customer_Age_Group), ''),

    CASE WHEN n.Total_Amount < 0 THEN 1 ELSE 0 END,

    CASE
        WHEN n.Coupon_Discount > n.Order_Value THEN 1
        ELSE 0
    END,

    CASE
        WHEN n.Order_Value IS NOT NULL
         AND n.Coupon_Discount IS NOT NULL
         AND n.Shipping_Cost IS NOT NULL
         AND n.Total_Amount IS NOT NULL
         AND ABS(n.Total_Amount -
             (n.Order_Value - n.Coupon_Discount
              + n.Shipping_Cost)) > 0.01
        THEN 1 ELSE 0
    END,

    CASE
        WHEN d.Order_Date IS NULL
          OR d.Delivery_Date IS NULL
          OR t.Order_Time IS NULL
        THEN 1 ELSE 0
    END,

    CASE
        WHEN n.Quantity IS NULL
          OR n.Unit_Price IS NULL
          OR n.Order_Value IS NULL
          OR n.Shipping_Cost IS NULL
          OR n.Coupon_Discount IS NULL
          OR n.Total_Amount IS NULL
          OR n.Customer_Age IS NULL
        THEN 1 ELSE 0
    END

FROM sales as r

Cross Apply
(
    SELECT
        TRY_CONVERT(DATE, r.Order_Date, 23) AS Order_Date,
        TRY_CONVERT(DATE, r.Delivery_Date, 23) AS Delivery_Date
) as d

Cross Apply
(
    SELECT TRY_CONVERT(TIME(0), r.Order_Time) AS Order_Time
) as t

Cross Apply
(
    SELECT
        TRY_CONVERT(INT, r.Quantity) AS Quantity,
        TRY_CONVERT(DECIMAL(18,2), r.Unit_Price) AS Unit_Price,
        TRY_CONVERT(DECIMAL(18,2), r.Order_Value) AS Order_Value,
        TRY_CONVERT(DECIMAL(18,2), r.Shipping_Cost) AS Shipping_Cost,
        TRY_CONVERT(DECIMAL(18,2), r.Coupon_Discount) AS Coupon_Discount,
        TRY_CONVERT(DECIMAL(18,2), r.Total_Amount) AS Total_Amount,
        TRY_CONVERT(DECIMAL(3,1), r.Rating) AS Rating,
        TRY_CONVERT(INT, r.Customer_Age) AS Customer_Age
) as n