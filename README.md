# Customer Insights Dashboard

Customer purchasing-behavior analysis using Python (pandas), PostgreSQL, and Power BI.

## Project overview

This project explores a public, cross-sectional customer shopping dataset to describe purchase amounts, product preferences, shipping choices, subscription status, and review ratings. It includes data preparation and exploratory analysis in Python, SQL analysis in PostgreSQL, an interactive Power BI report, and a business presentation.

**Important scope limitation:** the dataset contains one record per customer and no transaction dates or longitudinal customer history. Therefore, this project describes the provided records; it does not measure customer retention over time, churn, customer lifetime value (CLV), or causal effects.

[View interactive dashboard](https://app.powerbi.com/view?r=eyJrIjoiYTQ2MTJmOWYtOGUzMi00YzJhLTk3OGUtMzg0OTNiN2IzMGI2IiwidCI6ImZmNTk4ODcwLWQ3MjEtNDkyOS1hZTBiLTliYWZiYzA0ZGYyZCIsImMiOjR9)

## Dashboard preview

![Customer Insights Dashboard](assets/dashboard-preview.jpeg)

## Dataset

The source file contains 3,900 customer records and 18 columns, including demographics, product/category, recorded purchase amount, shipping type, subscription status, previous-purchase count, and review rating. Customer IDs are unique in this file. Review Rating has 37 missing values.

The source records are not a transaction-level dataset. The recorded purchase amount should not be interpreted as a customer's total historical spend or as company-wide revenue.

## Tools

- Python (pandas): inspection, cleaning, feature preparation, and exploratory analysis
- PostgreSQL: aggregation and KPI queries
- Power BI: interactive dashboard
- Gamma: business presentation

## Workflow

1. Load and inspect the CSV in pandas.
2. Check key uniqueness and missing values; impute missing review ratings using the median within each product category.
3. Create age-group and purchase-frequency features for descriptive analysis.
4. Load the prepared customer-level table into PostgreSQL.
5. Calculate descriptive metrics in SQL and present selected findings in Power BI.

## Dashboard highlights

- 3.9K customer records
- $59.76 average recorded purchase amount
- 3.75 average review rating (after the documented missing-value treatment; verify the report's exact calculation)
- 27% subscription status = Yes
- Clothing has the highest recorded purchase amount among categories
- Interactive filters for subscription status, gender, category, shipping type, and related customer attributes

## Findings

- **Subscription status:** customers marked Yes have a mean recorded purchase amount of $59.49, compared with $59.87 for customers marked No. This sample does not support the claim that subscribers spend more per recorded purchase.
- **Shipping:** Express averages $60.48 per record versus $58.46 for Standard (about 3.45% higher). This is a descriptive difference, not evidence that shipping type causes higher spending.
- **Reviews:** the overall mean is sensitive to the treatment of 37 missing ratings; the dashboard should disclose whether missing values are excluded or imputed.
- **Purchase history:** the dataset includes a previous-purchases count, but no dates or customer-level history over time. It cannot establish retention.

## Recommendations and limitations

Use these descriptive results to identify questions for further investigation, not as causal conclusions. For example, investigate why subscription status is not associated with a higher average recorded purchase amount in this sample, and validate any category or age-group targeting with additional data.

To analyze retention or CLV, obtain dated customer transactions or cohort-level history. To estimate the effect of shipping or subscriptions on spending, use a suitable design and control for relevant confounders.

## Reproducibility

- SQL queries: [customer_behavior_sql_queries.sql](customer_behavior_sql_queries.sql)
- Python analysis: [Customer_Shopping_Analysis.ipynb](Customer_Shopping_Analysis.ipynb)
- Dataset: [customer_shopping_behavior.csv](customer_shopping_behavior.csv)
