
SELECT * FROM customers c ;

-- Q1. What is the overall sales, order volumn,and profitability?

SELECT
    COUNT(DISTINCT o.Order_ID) AS total_orders,
    SUM(o.Quantity) AS total_units_sold,
    SUM(o.Sales_Amount) AS total_revenue,
    SUM(
        o.Sales_Amount - (o.Quantity * p.Cost_Price)
    ) AS total_profit
FROM Orders o
JOIN Products p
    ON o.Product_ID = p.Product_ID;
)


-- Q2. what is the monthly revenue trend?
SELECT 
   DATE_FORMAT(o.Sales_Amount, '%Y-%m') AS
   month ,
   SUM(Sales_Amount) AS monthly_revenue FROM orders o 
   GROUP BY DATE_FORMAT(o.Order_Date, '%Y-%m')
   ORDER BY month;

-- Q3. Which product categories generate the highest revenue and profit?

SELECT 
p.Category ,
SUM(o.quantity) AS units_sold,
SUM(o.sales_amount) AS revenue,
SUM(
o.Sales_Amount - (o.quantity * p.Cost_Price)
) AS profit
FROM orders o 
JOIN products p 
ON o.Product_ID = p.Product_ID 
GROUP BY p.Category 
ORDER BY revenue DESC;

-- Q4. Which are the Top 10 Products by Revenue?
SELECT
    p.Product_ID,
    p.Product_Name,
    p.Category,
    SUM(o.Quantity) AS units_sold,
    SUM(o.Sales_Amount) AS revenue
FROM Orders o
JOIN Products p
    ON o.Product_ID = p.Product_ID
GROUP BY
    p.Product_ID,
    p.Product_Name,
    p.Category
ORDER BY revenue DESC
LIMIT 10;

-- Question_5:- Which CustomersGenerate the Highest Revenue?

SELECT
    c.Customer_ID,
    c.Customer_Name,
    c.City,
    c.State,
    COUNT(DISTINCT o.Order_ID) AS total_orders,
    SUM(o.Sales_Amount) AS revenue
FROM Orders o
JOIN Customers c
    ON o.Customer_ID = c.Customer_ID
GROUP BY
    c.Customer_ID,
    c.Customer_Name,
    c.City,
    c.State
ORDER BY revenue DESC
LIMIT 20;

-- Question6:- How many customers purchased more than once?

SELECT 
COUNT(*) AS repeat_customers
FROM
(
  SELECT Customer_ID 
  FROM orders o 
  GROUP BY o.Customer_ID 
  HAVING COUNT(DISTINCT o.Order_ID) > 1 
  ) AS repeat_list;

-- Question7:- Which sellers are Contributing the most to business performance?
 SELECT
    s.Seller_ID,
    s.Seller_Name,
    s.City,
    s.Seller_Rating,
    SUM(o.Sales_Amount) AS revenue,
    SUM(
        o.Sales_Amount - (o.Quantity * p.Cost_Price)
    ) AS profit
FROM Orders o
JOIN Sellers s
    ON o.Seller_ID = s.Seller_ID
JOIN Products p
    ON o.Product_ID = p.Product_ID
GROUP BY
    s.Seller_ID,
    s.Seller_Name,
    s.City,
    s.Seller_Rating
ORDER BY revenue DESC
LIMIT 20;

-- QUESTION-8:- Does discounting help sales while maintaining Profitability?

SELECT 
   Discount,
   COUNT(DISTINCT Order_ID) AS total_orders,
   SUM(Quantity) AS unit_sold,
   SUM(Sales_Amount) AS revenue 
   FROM orders o 
   GROUP BY discount 
   ORDER BY discount ;

-- QUESTION_9:- Which Cities/States Generate the Highest Revenue?

SELECT 
   c.State,
   c.City,
   COUNT(DISTINCT Order_ID) AS total_orders,
   SUM(o.Sales_Amount) AS revenue FROM orders o 
   JOIN customers c 
   ON o.Customer_ID = c.Customer_ID 
   GROUP BY
   c.State, 
   c.city
   ORDER BY revenue;


-- QUESTION-10:- What is the distribution of orders across different order statuses?
 SELECT 
    Order_Status,
    COUNT(*) AS total_orders,
    SUM(Sales_Amount) AS total_revenue FROM orders o 
    GROUP BY order_status;

--------------------------------------------------------------------------------------------------------------------------------------------------------------
























