# SQL Learning Log

## December 18, 2026 — Data Quality Audit

### Objective
Practice identifying data-quality issues in the `thelook_ecommerce` dataset using SQL.

### Data Quality Checks

I performed five checks:

1. Duplicate IDs in `order_items`.
2. Items shipped before they were created.
3. Zero or negative prices.
4. Users with NULL or impossible ages.
5. Orders with no items.

### Results

| Check | Number of failures |
|---|---|
| Duplicate order_items IDs | [0] |
| Items shipped before creation | [36024 ] |
| Zero or negative prices | [0] |
| NULL ages | [0] |
| Impossible ages | [0] |
| Orders with no items | [0] |

### Business Impact

1. If there are many duplicate IDs in the `order_items` table, this could lead to inaccurate order and item counts, potentially causing operational problems and financial losses.
2. Zero or negative prices can distort financial calculations, making it difficult to determine the company's actual revenue and profitability.
3. Missing or impossible ages limit our ability to analyze customer demographics, which could affect future business decisions.

### What I Learned

[Write 2–3 sentences about what you learned today.]

### SQL Queries

SELECT
  COUNT(id) AS id_number,
  COUNT(DISTINCT id) AS number_distinct_id
FROM `bigquery-public-data.thelook_ecommerce.order_items`;

SELECT COUNT(id)
FROM `bigquery-public-data.thelook_ecommerce.order_items`
WHERE created_at > shipped_at;

SELECT COUNT(CASE WHEN sale_price <= 0 THEN 1 END)
FROM `bigquery-public-data.thelook_ecommerce.order_items`;

SELECT
  COUNTIF(age IS NULL) AS Null_ages,
  COUNTIF(age > 200 OR age < 0) AS Impossible_ages
FROM `bigquery-public-data.thelook_ecommerce.users`;

SELECT COUNTIF(num_of_item = 0) AS orders_with_no_items
FROM `bigquery-public-data.thelook_ecommerce.orders`;



