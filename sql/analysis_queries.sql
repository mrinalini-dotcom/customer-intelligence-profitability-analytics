CREATE DATABASE customer_intelligence;
USE customer_intelligence;
SHOW TABLES;
SELECT COUNT(*) FROM fact_customers;
SELECT COUNT(*) FROM dim_regions;
SELECT COUNT(*) FROM dim_occupations;
DESCRIBE dim_occupations;
ALTER TABLE dim_occupations
CHANGE COLUMN `ï»¿OccupationID` OccupationID TEXT;

/*========================================
EXECUTIVE KPI QUERY
========================================*/

SELECT
COUNT(*) AS Customers,
ROUND(SUM(EstimatedAnnualProfit),2) AS TotalProfit,
ROUND(AVG(EstimatedAnnualProfit),2) AS AvgProfit,
ROUND(AVG(AnnualIncome),2) AS AvgIncome,
ROUND(AVG(CreditScore),2) AS AvgCreditScore,
ROUND(AVG(MonthlySpend),2) AS AvgMonthlySpend
FROM fact_customers;

/*========================================
REGION ANALYSIS
========================================*/


SELECT
r.Region,
COUNT(*) Customers,
ROUND(SUM(f.EstimatedAnnualProfit),2) Profit,
ROUND(AVG(f.AnnualIncome),2) AvgIncome,
ROUND(AVG(f.CreditScore),2) AvgCreditScore
FROM fact_customers f
JOIN dim_regions r
ON f.RegionID=r.RegionID
GROUP BY r.Region
ORDER BY Profit DESC;

/*========================================
OCCUPATION ANALYSIS
========================================*/

SELECT
o.Occupation,
COUNT(*) Customers,
ROUND(AVG(f.AnnualIncome),2) AvgIncome,
ROUND(AVG(f.EstimatedAnnualProfit),2) AvgProfit,
ROUND(AVG(f.CreditScore),2) AvgCreditScore
FROM fact_customers f
JOIN dim_occupations o
ON f.OccupationID=o.OccupationID
GROUP BY o.Occupation
ORDER BY AvgProfit DESC;

/*========================================
RISK CATEGORY
========================================*/

SELECT
RiskCategory,
COUNT(*) Customers,
ROUND(AVG(CreditScore),2) CreditScore,
ROUND(AVG(EstimatedAnnualProfit),2) AvgProfit
FROM fact_customers
GROUP BY RiskCategory
ORDER BY CreditScore DESC;

/*========================================
HIGH VALUE CUSTOMERS
========================================*/

SELECT
HighValueFlag,
COUNT(*) Customers,
ROUND(AVG(AnnualIncome),2) AvgIncome,
ROUND(AVG(EstimatedAnnualProfit),2) AvgProfit,
ROUND(AVG(ProductsOwned),2) AvgProducts
FROM fact_customers
GROUP BY HighValueFlag;

/*========================================
CUSTOMER LIFETIME VALUE INDICATORS
========================================*/

SELECT
CASE
WHEN YearsCustomer >= 15 THEN '15+ Years'
WHEN YearsCustomer >= 10 THEN '10-14 Years'
WHEN YearsCustomer >= 5 THEN '5-9 Years'
ELSE '0-4 Years'
END AS CustomerTenure,
COUNT(*) Customers,
ROUND(AVG(EstimatedAnnualProfit),2) AvgProfit,
ROUND(AVG(ProductsOwned),2) AvgProducts
FROM fact_customers
GROUP BY CustomerTenure
ORDER BY AvgProfit DESC;

