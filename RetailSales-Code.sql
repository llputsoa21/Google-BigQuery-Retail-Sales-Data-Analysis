SELECT * FROM `bright-learn-retail-sales.Retail_Sales.Data` LIMIT 1000;

--Q1---WHERE
--Purpose: Filters the dataset to include only transactions that occurred in the year 2023. This ensures analysis is doneon the correct time period.

SELECT
  `Transaction ID`,
  Date,
  `Customer ID`,
  Gender,
  Age,
  `Product Category`,
  Quantity,
  `Price per Unit`,
  `Total Amount`
FROM `bright-learn-retail-sales.Retail_Sales.Data`
WHERE EXTRACT(YEAR FROM Date) = 2023;

/* =========================================================
   Q2 – Filtering + Conditions
   Purpose:
   Displays transactions where the Total Amount is higher
   than the average transaction value across the entire
   dataset. Used to identify high-value transactions.
   ========================================================= */

SELECT
  `Transaction ID`,
  Date,
  `Customer ID`,
  Gender,
  Age,
  `Product Category`,
  Quantity,
  `Price per Unit`,
  `Total Amount`
FROM `bright-learn-retail-sales.Retail_Sales.Data`
WHERE `Total Amount` >
(
  SELECT AVG(`Total Amount`)
  FROM `bright-learn-retail-sales.Retail_Sales.Data`
);


/* =========================================================
   Q3 – Aggregate Function
   Purpose:
   Calculates the total revenue by summing all transaction
   amounts. This is a key business KPI.
   ========================================================= */


SELECT
  SUM(`Total Amount`) AS Total_Revenue
FROM `bright-learn-retail-sales.Retail_Sales.Data`;



/* =========================================================
   Q4 – DISTINCT
   Purpose:
   Retrieves a unique list of all product categories in
   the dataset. Useful for understanding product mix and
   building dashboard filters.
   ========================================================= */

SELECT DISTINCT
  `Product Category`
FROM `bright-learn-retail-sales.Retail_Sales.Data`;

/* =========================================================
   Q5 – GROUP BY
   Purpose:
   Calculates the total quantity sold for each product
   category. Useful to analyse product demand and sales
   volume.
   ========================================================= */

SELECT
  `Product Category`,
  SUM(Quantity) AS Total_Quantity
FROM `bright-learn-retail-sales.Retail_Sales.Data`
GROUP BY `Product Category`;

/* =========================================================
   Q6 – CASE Statement
   Purpose:
   Creates an Age_Group column that segments customers into
   Youth, Adult, or Senior categories for easier analysis
   and reporting.
   ========================================================= */


SELECT
  `Customer ID`,
  Age,
  CASE
    WHEN Age < 30 THEN 'Youth'
    WHEN Age BETWEEN 30 AND 59 THEN 'Adult'
    ELSE 'Senior'
  END AS Age_Group
FROM `bright-learn-retail-sales.Retail_Sales.Data`;

/* =========================================================
   Q7 – Conditional Aggregation
   Purpose:
   Counts the number of high-value transactions (Total Amount
   greater than 500) for each gender.
   ========================================================= */

SELECT
  Gender,
  COUNTIF(`Total Amount` > 500) AS High_Value_Transactions
FROM `bright-learn-retail-sales.Retail_Sales.Data`
GROUP BY Gender;

/* =========================================================
   Q8 – HAVING Clause
   Purpose:
   Displays only product categories whose total revenue
   exceeds 5,000. Used to identify top-performing categories.
   ========================================================= */

SELECT
  `Product Category`,
  SUM(`Total Amount`) AS Total_Revenue
FROM `bright-learn-retail-sales.Retail_Sales.Data`
GROUP BY `Product Category`
HAVING SUM(`Total Amount`) > 5000;

/* =========================================================
   Q9 – Calculated Field
   Purpose:
   Creates a Unit_Cost_Category that classifies transactions
   as Cheap, Moderate, or Expensive based on Price per Unit.
   ========================================================= */

SELECT
  `Transaction ID`,
  `Price per Unit`,
  CASE
    WHEN `Price per Unit` < 50 THEN 'Cheap'
    WHEN `Price per Unit` BETWEEN 50 AND 200 THEN 'Moderate'
    ELSE 'Expensive'
  END AS Unit_Cost_Category
FROM `bright-learn-retail-sales.Retail_Sales.Data`;

/* =========================================================
   Q10 – WHERE + CASE
   Purpose:
   Filters customers aged 40 and above and classifies their
   transactions into High or Low spending levels based on
   Total Amount.
   ========================================================= */

SELECT
  `Customer ID`,
  Age,
  `Total Amount`,
  CASE
    WHEN `Total Amount` > 1000 THEN 'High'
    ELSE 'Low'
  END AS Spending_Level
FROM `bright-learn-retail-sales.Retail_Sales.Data`
WHERE Age >= 40;

