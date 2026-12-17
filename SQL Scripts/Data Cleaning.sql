use ECommerce_Sales
select * from Cleaned_Sales_Data    

-- Update Null Values 
Update Cleaned_Sales_Data
set Coupon_Code = 0
where Coupon_Code is NULL

UPDATE dbo.Cleaned_Sales_Data
Set Rating = (
    select AVG(Rating)
    FROM dbo.Cleaned_Sales_Data
    where Rating IS NOT NULL
)
where Rating IS NULL

update dbo.Cleaned_Sales_Data
Set Review_Text = ' '
where Review_Text is NULL

Update Cleaned_Sales_Data
set Total_Amount = ABS(Total_Amount)
where Total_Amount < 0

select Top 20 * from dbo.Cleaned_Sales_Data

--Count How many negative ,mismatches & Invalid values
SELECT
    COUNT(*) AS Total_Records,
    SUM(CAST(Is_Negative_Total_Amount AS INT))AS Negative_Amounts,
    SUM(CAST(Is_Discount_Exceeds_Order_Value AS INT))AS Excessive_Discounts,
    SUM(CAST(Is_Financial_Mismatch AS INT))AS Financial_Mismatches,
    SUM(CAST(Is_Invalid_Date AS INT))AS Invalid_Dates,
    SUM(CAST(Is_Invalid_Numeric AS INT))AS Invalid_Numeric_Values
FROM dbo.Cleaned_Sales_Data
