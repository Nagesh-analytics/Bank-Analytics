create database Bank_Analytics;
use bank_analytics;

--- Kpi-1 ---
--- Year Wise Loan Amount Stats ----
select year,sum(loan_amnt) Loan_amount from finance_1_c group by year order by year ;

--- Kpi-2 ---
--- Grade and Sub Grade Wise revol_bal ----
select grade,sub_grade,sum(revol_bal) as Total_revol_balance from finance_1_c inner join  finance_2_c
on finance_1_c.id=finance_2_c.id group by grade,sub_grade order by grade asc;

--- kpi-3 ---
--- Total Payment for Verified Status Vs Non Verified Status ---
SELECT 
    finance_1_c.verification_status,
    SUM(finance_2_c.total_pymnt) AS total_payment
FROM finance_1_c 
INNER JOIN finance_2_c
    ON finance_1_c.id = finance_2_c.id
WHERE finance_1_c.verification_status IN ('Verified', 'Not Verified')
GROUP BY finance_1_c.verification_status;

--- Kpi-4 ---
--- State Wise and Month Wise Loan Status ---
select year,month,loan_status,count(id) as total_loans from finance_1_c group by year,month,loan_status
 order by year,FIELD(month, 'Jan','Feb','Mar','Apr','May','Jun',
                 'Jul','Aug','Sep','Oct','Nov','Dec'),loan_status;

--- Kpi-5 ----
--- Home Ownership Vs Last Payment Date Stats ----
SELECT 
    finance_1_c.home_ownership,
    finance_2_c.last_pymnt_d,
    COUNT(finance_1_c.id)             AS total_loans,
    SUM(finance_2_c.last_pymnt_amnt)  AS total_last_payment,
    AVG(finance_2_c.last_pymnt_amnt)  AS avg_last_payment,
    MIN(finance_2_c.last_pymnt_amnt)  AS min_last_payment,
    MAX(finance_2_c.last_pymnt_amnt)  AS max_last_payment
FROM finance_1_c 
INNER JOIN finance_2_c
    ON finance_1_c.id = finance_2_c.id
GROUP BY finance_1_c.home_ownership, finance_2_c.last_pymnt_d
ORDER BY finance_1_c.home_ownership, finance_2_c.last_pymnt_d;