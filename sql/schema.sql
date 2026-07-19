-- =====================================================
-- Database Schema
-- Project: Customer Intelligence & Profitability Analytics
-- =====================================================

-- Table: fact_customers

CustomerID              TEXT
Age                     INT
Gender                  TEXT
RegionID                TEXT
OccupationID            TEXT
AnnualIncome            DOUBLE
YearsCustomer           INT
ProductsOwned           INT
MonthlySpend            DOUBLE
TransactionsPerMonth    INT
CreditScore             INT
SavingsBalance          DOUBLE
InvestmentBalance       DOUBLE
LoanBalance             DOUBLE
ComplaintsLastYear      INT
DigitalUsageScore       INT
EstimatedAnnualProfit   DOUBLE
HighValueFlag           TEXT
RiskCategory            TEXT

---------------------------------------------------------

-- Table: dim_regions

RegionID                TEXT
Region                  TEXT

---------------------------------------------------------

-- Table: dim_occupations

OccupationID            TEXT
Occupation              TEXT