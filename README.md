# HR Attrition Analysis using SQL

## Overview

This project analyzes employee attrition patterns using structured SQL queries to identify key drivers and recommend data-driven retention strategies.
The objective was to determine whether attrition is uniformly distributed or concentrated within specific employee segments.

## Dataset

- 1,470 employees
- Variables include: Age, Department, Job Role, Overtime, Monthly Income, Work Experience, Attrition

## Business Problem

The organization faced rising attrition levels leading to:

- Increased hiring and onboarding costs
- Operational disruption
- Loss of institutional knowledge

This analysis aims to isolate structural attrition drivers and quantify their impact.

## Key Findings

- Employees working overtime have a 30% attrition rate vs 10% for non-overtime employees.
- Early-career employees (0–2 years experience) exhibit 43% attrition.
- Employees aged 18–24 show 39% attrition.
- Overtime increases attrition across all departments:
  - Sales: 13% → 37%
  - R&D: 8% → 27%
  - HR: 15% → 29%
- Compensation and commute distance were not significant attrition drivers.

## Core Insight

Attrition is structurally concentrated among early-career employees and significantly amplified by overtime exposure.

## Tools Used

- PostgreSQL
- SQL (CTEs, Aggregation, Conditional Logic)
- Data Segmentation & Risk Analysis

## Strategic Recommendations

- Lifecycle-based overtime control
- Structured onboarding workload ramp-up
- Overtime governance framework
- Targeted retention in frontline roles
- Improve workforce planning in sales and R&D
