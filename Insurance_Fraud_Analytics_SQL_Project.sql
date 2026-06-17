CREATE DATABASE InsuranceFraudAnalytics;
USE InsuranceFraudAnalytics;

CREATE TABLE InsuranceClaims
(
    months_as_customer INT,
    age INT,
    policy_number BIGINT,
    policy_bind_date DATE,
    policy_state VARCHAR(10),
    policy_csl VARCHAR(20),
    policy_deductable INT,
    policy_annual_premium DECIMAL(10,2),
    umbrella_limit BIGINT,
    insured_zip BIGINT,
    insured_sex VARCHAR(20),
    insured_education_level VARCHAR(100),
    insured_occupation VARCHAR(100),
    insured_hobbies VARCHAR(100),
    insured_relationship VARCHAR(50),
    capital_gains INT,
    capital_loss INT,
    incident_date DATE,
    incident_type VARCHAR(100),
    collision_type VARCHAR(100),
    incident_severity VARCHAR(50),
    authorities_contacted VARCHAR(100),
    incident_state VARCHAR(10),
    incident_city VARCHAR(100),
    incident_location VARCHAR(255),
    incident_hour_of_the_day INT,
    number_of_vehicles_involved INT,
    property_damage VARCHAR(10),
    bodily_injuries INT,
    witnesses INT,
    police_report_available VARCHAR(10),
    total_claim_amount INT,
    injury_claim INT,
    property_claim INT,
    vehicle_claim INT,
    auto_make VARCHAR(100),
    auto_model VARCHAR(100),
    auto_year INT,
    fraud_reported VARCHAR(5)
);

SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';

SELECT COUNT(*) AS TotalRows
FROM InsuranceClaims;

SELECT COUNT(*) AS TotalRows
FROM [dbo].[Worksheet in Case Study question 2];

DROP TABLE InsuranceClaims;

EXEC sp_rename
'Worksheet in Case Study question 2',
'InsuranceClaims';

SELECT COUNT(*)
FROM InsuranceClaims;

Select count(*) as total_records
FROM InsuranceClaims;

Select top 10* 
FROM InsuranceClaims;

Select fraud_reported, count(*) as total_cases
from InsuranceClaims
Group by fraud_reported;

Select distinct incident_state 
From InsuranceClaims;

Select distinct incident_type
From InsuranceClaims;

SELECT *
FROM InsuranceClaims
WHERE fraud_reported = 1;

Select policy_number, total_claim_amount
from InsuranceClaims
where Total_claim_amount >50000;

SELECT *
FROM InsuranceClaims
WHERE incident_state = 'NY';

Select top 10 policy_number, total_claim_amount
from InsuranceClaims
order by total_claim_amount DESC;

Select top 10 policy_number, total_claim_amount
from InsuranceClaims
order by total_claim_amount ASC;

Select  sum(total_claim_amount) as total_claim_amount
from InsuranceClaims;

Select  avg(total_claim_amount) as avg_claim_amount
from InsuranceClaims;

Select  min(total_claim_amount) as min_claim
from InsuranceClaims;

Select  max(total_claim_amount) as max_claim
from InsuranceClaims;

Select count(*) as total_customers
from InsuranceClaims;

Select fraud_reported, count(*) *100.0/sum(count(*)) over() As Fraud_percentage
from InsuranceClaims
Group by fraud_reported;

Select incident_state, count(*) as total_claims
from InsuranceClaims
Group by incident_state
having count(*) >50;

Select incident_state, avg(total_claim_amount) as Avgclaim
from InsuranceClaims
Group by incident_state
having avg(total_claim_amount) >50000;

Select policy_number, total_claim_amount , 
case when total_claim_amount >=70000 then 'High Risk'
when total_claim_amount >=40000 then 'Medium Risk'
else 'low Risk'
End as RiskCategory 
From InsuranceClaims;

Select policy_number, total_claim_amount ,
ROW_NUMBER() over(order by  total_claim_amount DESC) as RowNum
from InsuranceClaims;

Select policy_number, total_claim_amount ,
Rank() over(order by  total_claim_amount DESC) as claimrank
from InsuranceClaims;

Select policy_number, total_claim_amount ,
Dense_Rank() over(order by  total_claim_amount DESC) as DenseRank
from InsuranceClaims;

Select incident_date, total_claim_amount , 
LAG ( total_claim_amount ) over(order by incident_date) as Previousclaim
from insuranceClaims;

Select incident_date, total_claim_amount , 
Lead ( total_claim_amount ) over(order by incident_date) as Nextclaim
from insuranceClaims;

With highvalueclaims as (
Select * from InsuranceClaims
where total_claim_amount>50000)
Select * from highvalueclaims;
##Customer
Select policy_number, insured_sex, insured_education_level, age into customers 
from InsuranceClaims;
##Policy 
SELECT policy_number, Policy_state, policy_csl, policy_deductable, policy_annual_premium into policies
FROM InsuranceClaims;
## Claims 
SELECT policy_number, incident_date, incident_type, incident_severity, total_claim_amount, fraud_reported into claims
FROM InsuranceClaims;

Select c.policy_number, c.age, c1.Total_claim_amount
from Customers c
Inner join claims c1 on c.policy_number=c1.policy_number;

Select c.policy_number, c.age, c1.Total_claim_amount
from Customers c
left join claims c1 on c.policy_number=c1.policy_number;

Select c.policy_number, c.age, c1.Total_claim_amount
from Customers c
Right join claims c1 on c.policy_number=c1.policy_number;

Select c.policy_number, c.age, c1.Total_claim_amount
from Customers c
full outer join claims c1 on c.policy_number=c1.policy_number;

CREATE VIEW vw_StateClaims
as
Select incident_state, count(*) As totalclaims
From InsuranceClaims
Group by incident_state;


SELECT *
FROM vw_StateClaims;

CREATE PROCEDURE usp_stateclaims
as 
begin 
select incident_state, count(*) as totalclaims
from InsuranceClaims
Group by incident_state;
END;

EXEC usp_StateClaims;