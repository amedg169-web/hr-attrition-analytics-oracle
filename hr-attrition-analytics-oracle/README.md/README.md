# HR Attrition Analytics – Oracle SQL Project  

## Executive Summary  

Employee attrition is one of the most critical challenges facing HR departments.  
This project analyzes employee turnover using Oracle SQL to uncover patterns, identify risk factors, and provide actionable business insights.

The goal is to transform raw HR data into strategic information that supports data-driven decision-making.

---

## Project Scope  

This project includes:

- Relational database design
- HR data modeling
- Advanced SQL analytics
- Turnover rate calculation
- Department-level attrition analysis
- Salary and satisfaction impact analysis

---

## Business Questions Answered  

- What is the overall attrition rate?
- Which departments have the highest turnover?
- Is low salary correlated with attrition?
- How does job satisfaction affect retention?
- Are early-tenure employees more likely to leave?

---

## Database Structure  

Main Table: HR_EMPLOYEES  

Key Columns:
- Employee_ID (Primary Key)
- Age
- Gender
- Department
- Job_Role
- Monthly_Income
- Years_At_Company
- Job_Satisfaction
- Attrition (Yes/No)

---

## Technical Implementation  

Key SQL Concepts Used:

- COUNT()
- AVG()
- GROUP BY
- HAVING
- CASE Statements
- Subqueries
- Stored Procedure (Yearly Turnover Calculation)

Turnover Formula Used:

Turnover Rate =  
(Number of Employees Who Left ÷ Total Employees) × 100

---

## Key Insights  

- Lower income employees show higher attrition rates.
- Employees with low job satisfaction are more likely to leave.
- Certain departments experience significantly higher turnover.
- Early-tenure employees represent a major attrition segment.

---

## Tools & Technologies  

- Oracle Database  
- Oracle SQL Developer  
- SQL & PL/SQL  

---

## Project Structure  

hr-attrition-analytics-oracle/
│
├── database/
├── analytics/
├── documentation/
│   ├── ER_Diagram.png
│   └── HR_Attrition_Analytics.pdf
│
└── README.md

---

## Author  

Ahmed Galal  
HR Data Analytics Project  
2026  