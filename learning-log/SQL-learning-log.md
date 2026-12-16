# SQL Learning Log

This document tracks my progress in SQL, focusing on data analysis, business metrics, and analytical problem-solving.

---

## December 15, 2026 – Monthly Revenue Analysis

### Topics studied
- DATE_TRUNC()
- LAG()
- Aggregate functions
- Common Table Expressions (CTEs)
- SAFE_DIVIDE()
- Month-over-month (MoM) growth

### Task completed

Created a SQL query calculating:
- Monthly revenue
- Order count
- Average order value (AOV)
- Month-over-month revenue change

### Data cleaning decision

Excluded cancelled and returned items from the analysis to focus on items that were not ultimately returned.

### Data validation

Compared the sum of monthly revenue against the all-time revenue.

Both totals matched approximately $10,740,785.08.

### Challenges and questions
- Difference between current order status and historical refunds.
- Understanding how returns affect historical revenue reporting.

### Key takeaways
- DATE_TRUNC() groups dates into specific periods.
- LAG() retrieves values from previous rows.
- SAFE_DIVIDE() handles division-by-zero situations.
- Current order status does not necessarily represent historical financial transactions.
