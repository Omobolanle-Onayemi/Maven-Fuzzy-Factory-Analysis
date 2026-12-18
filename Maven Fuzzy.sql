USE [Maven Fuzzy Factory];


---1. What is the total number of unique orders?
SELECT COUNT(DISTINCT order_id) AS Total_Unique_Orders
FROM orders_mav;


---2. What is the total revenue generated?
SELECT  SUM(price_usd) AS Total_Revenue
FROM order_items;


---3. Which five products generate the highest revenue?
SELECT TOP 5
    p.product_name,
    SUM(i.price_usd) AS Total_Revenue
FROM order_items i
JOIN products p ON i.product_id = p.product_id
GROUP BY p.product_name
ORDER BY Total_Revenue DESC;



---4. Which product categories or product types perform best, where available?
SELECT
    p.product_name,
    SUM(i.price_usd) AS Total_Revenue,
    COUNT(*) AS Items_Sold
FROM order_items i
JOIN products p ON i.product_id = p.product_id
GROUP BY p.product_name
ORDER BY Total_Revenue DESC;


---5. Which marketing sources generate the most website sessions?
SELECT
    CASE WHEN utm_source = 'NULL' THEN 'No UTM Source Recorded' ELSE utm_source END AS Marketing_Source,
    COUNT(*) AS Total_Sessions
FROM website_sessions
GROUP BY CASE WHEN utm_source = 'NULL' THEN 'No UTM Source Recorded' ELSE utm_source END
ORDER BY Total_Sessions DESC;


---6. Which device type generates the most website traffic?
SELECT
    device_type,
    COUNT(*) AS Total_Sessions
FROM website_sessions
GROUP BY device_type
ORDER BY Total_Sessions DESC;


---7. What is the website session-to-order conversion rate?
SELECT
    (SELECT COUNT(DISTINCT order_id) FROM orders_mav) AS Total_Orders,
    (SELECT COUNT(DISTINCT website_session_id) FROM website_sessions) AS Total_Sessions,
    CAST(
        (SELECT COUNT(DISTINCT order_id) FROM orders_mav) * 100.0
        / (SELECT COUNT(DISTINCT website_session_id) FROM website_sessions)
        AS DECIMAL(5,2)) AS Conversion_Rate_Percent;


---8. What is the total number and value of refunds?
SELECT
    COUNT(DISTINCT order_item_refund_id) AS Total_Refunds,
    CAST(SUM(refund_amount_usd) AS DECIMAL(12,2)) AS Total_Refund_Value
FROM order_item_refunds;


---9. Which months recorded the highest and lowest revenue?
SELECT
    YEAR(TRY_CONVERT(datetime2, created_at, 101))  AS Order_Year,
    MONTH(TRY_CONVERT(datetime2, created_at, 101)) AS Order_Month,
    SUM(price_usd) AS Monthly_Revenue
FROM order_items
GROUP BY YEAR(TRY_CONVERT(datetime2, created_at, 101)),
         MONTH(TRY_CONVERT(datetime2, created_at, 101))
ORDER BY Monthly_Revenue DESC;


---10. What is the average order value?
SELECT CAST(SUM(price_usd) * 1.0 / COUNT(DISTINCT order_id) AS DECIMAL(10,2)) AS Average_Order_Value
FROM orders_mav;