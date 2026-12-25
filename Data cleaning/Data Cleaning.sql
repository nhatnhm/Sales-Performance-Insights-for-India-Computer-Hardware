-- Remove "Paris & New York" market
select *
from markets
where markets_name not in ('New York', 'Paris');

-- Convert exchange rate "USD" to "INR" for column 'sales_amount' (rate 83.14, same as the Power BI file)
-- 'cost_price' and 'profit_margin' are already stored in INR, so they are not converted
SELECT 
    product_code,
    customer_code,
    market_code,
    order_date,
    sales_qty,
    CASE 
        WHEN currency = 'USD' THEN sales_amount * 83.14
        ELSE sales_amount
    END AS sales_amount,
    CASE 
        WHEN currency = 'USD' THEN 'INR'
        ELSE currency
    END AS currency,
    profit_margin_percentage,
    profit_margin,
    cost_price
FROM 
    transactions


