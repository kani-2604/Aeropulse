
## ✈️ AeroPulse – Indian Aviation Analytics

## Airline Operations & Aviation Traffic Intelligence using MySQL

## 📌 Project Overview

AeroPulse is a SQL-based data analytics project focused on exploring Indian aviation operations and passenger traffic patterns.

The project analyses airline performance, airport traffic, domestic routes, state-wise and regional aviation activity, and historical passenger trends using MySQL.

The objective is to transform raw aviation datasets into meaningful business insights through structured SQL analysis.

## 🎯 Project Objectives

- Analyse airline-wise passenger traffic and operational performance.
- Identify major airports based on passenger, aircraft movement, and freight traffic.
- Explore high-traffic domestic routes.
- Compare aviation activity across Indian states and regions.
- Examine monthly and yearly passenger traffic trends.
- Apply advanced SQL techniques to identify patterns and rankings.
- Generate actionable business insights from aviation data.

## 🛠️ Tools & Technologies

- **Database:** MySQL 8.0.44
- **Query Environment:** MySQL Workbench
- **Query Language:** SQL
- **Documentation:** Markdown
- **Version Control:** Git and GitHub

## 📂 Dataset Information

The project uses seven aviation datasets containing operational, passenger, airport, route, regional, and state-level information.

| Table | Description |
|---|---|
| `operating_stats` | Airline operational and passenger statistics |
| `airport_traffic` | Airport-wise passenger, movement, and freight traffic |
| `category_monthly` | Monthly aviation statistics by category |
| `region_monthly` | Region-wise aviation performance |
| `report_card` | Aviation report and performance records |
| `routes_domestic` | Domestic route passenger and cargo information |
| `state_traffic_monthly` | State-wise monthly aviation traffic |

## 🗄️ Database Design

The database consists of seven structured tables with primary keys defined according to their record identifiers and business dimensions.

The Entity Relationship Diagram (ERD) illustrates the database structure and table relationships.

![AeroPulse ER Diagram](ER_Diagram.png)

## 🔍 Analysis Performed

### 1. Data Preparation & Validation
- Imported seven datasets into MySQL.
- Examined table structures and data types.
- Checked missing values and duplicate records.
- Validated date formats and numerical values.
- Verified primary key constraints.

### 2. Exploratory Data Analysis
- Dataset overview and record distribution.
- Descriptive statistical analysis.
- Category-wise analysis.
- Monthly and yearly trend analysis.
- Comparative analysis across airlines, airports, routes, states, and regions.

### 3. Advanced SQL Analysis
- Common Table Expressions (CTEs).
- Subqueries.
- Aggregate functions.
- Window functions.
- `RANK()` and `DENSE_RANK()`.
- `LAG()` for previous-period comparisons.
- Running totals using `SUM() OVER()`.
- Month-over-month and year-over-year growth analysis.

## 📊 Key Business Insights

A total of **16 business insights** were identified.

Some major findings include:

- IndiGo recorded the highest cumulative passenger traffic among individual airlines, with approximately 943.74 million passengers.
- Delhi airport ranked first in passenger traffic among the analysed airports, with approximately 751.49 million passengers.
- Bengaluru–Delhi emerged as the busiest domestic route in the analysed route results, with approximately 45.48 million combined passengers.
- Southern India recorded the highest regional passenger traffic, with approximately 1.16 billion passengers.
- Scheduled domestic services accounted for the largest passenger volume.
- Passenger traffic experienced a major decline in 2020, followed by a strong recovery in subsequent years.

For detailed findings, refer to **[AeroPulse Aviation Intelligence Brief](AeroPulse_Insights.md)**.

## 📈 Project Outcomes

- Developed practical experience in SQL-based data analysis.
- Worked with multiple structured datasets.
- Applied analytical SQL techniques to identify trends and comparisons.
- Converted query results into meaningful business insights.
- Strengthened data interpretation and problem-solving skills.

## 📁 Project Structure

```text
AeroPulse/
│
├── data/
├── SQL/
│   └── Airline_Operations_Analysis.sql
│
├── ER_Diagram.png
├── AeroPulse_Insights.md
├── project_conclusions.md
└── README.md
```

## 📝 Conclusion

AeroPulse demonstrates the application of MySQL in analysing Indian aviation operations and passenger traffic.

The project highlights how SQL can be used to explore large datasets, compare performance, identify historical trends, and generate meaningful business insights to support data-driven decision-making.

---

**Project:** AeroPulse – Indian Aviation Analytics  
**Domain:** Data Analytics | Aviation  
**Database:** MySQL 8.0.44