-- Query 1: Total Customers and Overall Churn Rate

SELECT
    COUNT(*) AS Total_Customers,
    SUM(Exited) AS Churned_Customers,
    ROUND(AVG(Exited) * 100, 2) AS Churn_Rate
FROM customers;


-- Query 2: Churn Rate by Geography

SELECT
    Geography,
    COUNT(*) AS Total_Customers,
    SUM(Exited) AS  Churn_Customers,
    ROUND(AVG(Exited) * 100, 2) AS Churn_Rate
FROM customers
GROUP BY Geography
ORDER BY Churn_Rate DESC;

-- Query 3: Churn Rate by Active Membership

SELECT
    CASE
        WHEN IsActiveMember = 1 THEN 'Active'
        WHEN IsActiveMember = 0 THEN 'Inactive'
        ELSE 'Unknown'
    END AS Membership_Status,

    COUNT(*) AS Total_Customers,
    SUM(Exited) AS Churned_Customers,
    ROUND(AVG(Exited) * 100, 2) AS Churn_Rate

FROM customers

GROUP BY IsActiveMember
ORDER BY Churn_Rate DESC;

-- Query 4: Churn Rate by Number of Products Using CTE

WITH Product_Churn AS (
    SELECT 
        NumOfProducts,
        COUNT(*) AS Total_Customers,
        SUM(Exited) AS Churned_Customers,
        ROUND(AVG(Exited) * 100, 2) AS Churn_Rate
    FROM customers
    GROUP BY NumOfProducts
)

SELECT
    NumOfProducts,
    Total_Customers,
    Churned_Customers,
    Churn_Rate
FROM Product_Churn
ORDER BY NumOfProducts;

-- Query 5: Churn Contribution by Number of Products
-- Using Window Funciton

WITH Product_Churn AS (
    SELECT
        NumOfProducts,
        COUNT(*) AS Total_Customers,
        SUM(Exited) AS Churned_Customers
    FROM customers
    GROUP BY NumOfProducts
)

SELECT
    NumofProducts,
    Total_Customers,
    Churned_Customers,

    ROUND(
        Churned_Customers * 100.0 / Total_Customers,
        2
    ) AS Churn_Rate,

    ROUND(
        Churned_Customers * 100.0 / 
        SUM(Churned_Customers) OVER (),
        2 
    ) AS Churn_Contribution

FROM Product_Churn
ORDER BY Churn_Contribution DESC;
