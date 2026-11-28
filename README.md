# Olist E-Commerce Business Analysis Using SQL

## Project overview
An end-to-end SQL portfolio project analyzing historical Brazilian e-commerce transactions to identify sales trends, customer purchasing behaviour, product performance and logistics improvement opportunities.

## Tools and skills
- MySQL 8.0 and MySQL Workbench
- Data cleaning and validation, multi-table joins, aggregate functions
- Common table expressions (CTEs), window functions (LAG, SUM OVER), conditional aggregation and date functions
- KPI development and business recommendations

## Dataset
Source: [Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce).

Eight analytical tables containing 550,759 imported records in total:

| Table | Records |
|---|---:|
| customers | 99,441 |
| orders | 99,441 |
| order_items | 112,650 |
| order_payments | 103,886 |
| order_reviews_clean | 99,224 |
| products_clean | 32,951 |
| sellers | 3,095 |
| category_translation | 71 |

The geolocation dataset was not included in the analysis.

## Key performance indicators

| KPI | Result |
|---|---:|
| Delivered merchandise sales (BRL) | R$13,221,498.11 |
| Delivered orders | 96,478 |
| Unique customers | 93,358 |
| Average order value | R$137.04 |
| Repeat customers | 2,801 |
| Repeat purchase rate | 3.00% |
| Average delivery duration | 12.50 calendar days |
| On-time delivery rate | 93.23% |
| Late delivery rate | 6.77% |

## Key business findings

### Sales performance
- November 2017 recorded the highest monthly merchandise sales (R$987,765.37) and 7,289 delivered orders.
- January 2018 sales were approximately 727% higher than January 2017, primarily driven by increased order volume.

### Customer behaviour
- Only 3.00% of observed customers made more than one delivered purchase.
- Repeat customers contributed approximately 5.51% of merchandise sales.
- Repeat customers spent approximately R$260 per customer, compared with R$138 for one-time customers.

### Product performance
- Health & Beauty led merchandise sales at R$1.23 million.
- Bed, Bath & Table led unit sales with 10,953 items.
- Office Furniture had an average customer rating of 3.64/5 and an average delivery duration of 20.59 days.

### Logistics and customer satisfaction
- On-time deliveries averaged 4.29/5, compared with 2.27/5 for late deliveries.
- Alagoas had the highest late delivery rate (21.41%).
- Sao Paulo and Rio de Janeiro accounted for approximately 50.73% of late deliveries.
- Audio had the highest late delivery rate (11.78%) among categories with at least 100 delivered orders in the analysis.

## Business recommendations
1. Test targeted retention campaigns and measure incremental repeat purchases.
2. Prioritize logistics improvements in Sao Paulo and Rio de Janeiro while investigating high delay rates in Alagoas.
3. Investigate dispatch, packaging and carrier performance in Office Furniture and Audio.
4. Introduce proactive delay notifications and monitor customer satisfaction.
5. Prioritize availability in high-volume categories; assess costs and margins before expanding investment.

See [Business Insights](business_insights.md) for the detailed analysis.

## Project structure

```text
olist-ecommerce-sql-analysis/
├── SQL/
│   ├── 00_data_exploration.sql
│   ├── 01_data_validation.sql
│   ├── 02_sales_analysis.sql
│   ├── 03_customer_analysis.sql
│   ├── 04_product_analysis.sql
│   └── 05_delivery_analysis.sql
├── business_insights.md
└── README.md
```

## Methodology and reproduction
1. Download the source CSV files from Kaggle and create the `olist_ecommerce` database in MySQL.
2. Import the datasets using the table names above (omit geolocation). For reviews, retain review_id, order_id, review_score, review_creation_date and review_answer_timestamp. For products, retain product_id and product_category_name, replacing missing categories with `unknown`.
3. Ensure the category translation columns are named `product_category_name` and `product_category_name_english`. Correct any byte-order-mark prefix introduced during import.
4. Run the scripts in numerical order, using the `olist_ecommerce` database. Review row counts and validation results before analysis.
5. Use customer_unique_id to identify repeat customers. Deduplicate orders within product categories and aggregate reviews at order level before joining where required.

## Limitations
- Merchandise sales are the sum of item prices for delivered orders, excluding freight; they are not Olist's net revenue or profit.
- Eight delivered orders with missing delivery dates were excluded from delivery-duration calculations. Delivery comparisons also require an estimated delivery date.
- Delivery durations use calendar-day differences; on-time status compares calendar dates.
- Category delivery and rating comparisons use a minimum of 100 relevant orders. Multi-category orders may contribute to multiple categories.
- Rating comparisons exclude orders without matching reviews and show association, not causation.
- Repeat purchase rate describes the observed historical dataset, not lifetime retention. Dataset boundary months may be incomplete.
- Import and cleaning steps were performed manually; automated ingestion and schema creation scripts are not included.

## Author
Abhijeeth Ramagiri — BBA Business Analytics graduate
