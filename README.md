# SaaS Customer Lifetime Value (CLV) Analysis - SQL Project

## 📊 Project Overview

Comprehensive SQL-based analysis calculating Customer Lifetime Value (CLV) for a SaaS business using MySQL. This project demonstrates advanced SQL techniques including multi-table JOINs, window functions, CTEs, and cohort analysis.

## 🎯 Business Problem

Understanding customer lifetime value is critical for SaaS businesses to:
- Optimize customer acquisition spending (CAC vs LTV)
- Identify high-value customer segments
- Forecast revenue retention
- Make data-driven pricing decisions

## 📁 Project Structure

```
saas-customer-lifetime-value-sql/
├── schema.sql                          # Database schema (4 tables)
├── generate_sample_data.py             # Python script to generate sample data
├── queries/
│   └── 01_simple_clv_calculation.sql   # CLV calculation queries
├── results/
│   └── clv_by_customer.csv             # Analysis results
├── data/                               # Data directory
├── visualizations/                     # Visualization outputs
├── .gitignore                          # Git ignore rules
└── README.md                           # This file
```

## 🗄️ Database Schema

**Tables:**
- `customers` - Customer demographics and signup information
- `subscriptions` - Subscription history (upgrades, downgrades)
- `invoices` - Payment records
- `usage_data` - Monthly usage metrics

## 🔍 Key SQL Techniques Demonstrated

- ✅ Multi-table JOINs (4+ tables)
- ✅ CTEs (WITH clauses)
- ✅ Window functions (LAG, LEAD, PARTITION BY)
- ✅ Cohort analysis
- ✅ Date/time calculations
- ✅ Aggregations and GROUP BY
- ✅ Subqueries
- ✅ CASE statements

## 📈 Key Findings

*(Analysis results based on generated sample data)*

- Average CLV calculated across customer base
- Segmentation by subscription tier (Starter, Professional, Enterprise)
- Customer lifetime and retention metrics
- Revenue patterns and trends

## 🚀 How to Run This Project

### 1. Setup MySQL:
```sql
CREATE DATABASE saas_clv_analysis;
USE saas_clv_analysis;
```

### 2. Create Tables:
```sql
SOURCE schema.sql;
```

### 3. Generate Sample Data:
```bash
python generate_sample_data.py
```

### 4. Run Analysis Queries:
```sql
SOURCE queries/01_simple_clv_calculation.sql;
```

## 💡 Business Recommendations

Based on this analysis framework, businesses can:
- Identify high-value customer segments for targeted retention
- Optimize pricing strategies across different tiers
- Calculate acceptable CAC based on LTV ratios
- Predict revenue churn and plan accordingly
- Focus resources on customer segments with highest CLV

## 🛠️ Tools Used

- **MySQL 8.0** - Database management system
- **Python** - Sample data generation
- **Git/GitHub** - Version control
- **SQL** - Data analysis and querying

## 📊 Sample Queries Included

- Customer Lifetime Value calculation
- Revenue analysis by customer segment
- Subscription tier analysis
- Customer retention metrics

## 👤 Author

**GitHub:** [@Gaurav-XD](https://github.com/Gaurav-XD)

## 📝 License

This project is open source and available under the MIT License.

## 🎓 Learning Outcomes

This project demonstrates proficiency in:
- Advanced SQL query writing
- Database design and normalization
- Business metrics calculation
- Data analysis for SaaS businesses
- Python-SQL integration

---

**Note:** This project uses synthetic data generated for demonstration purposes. The methodology can be applied to real-world SaaS business data.
