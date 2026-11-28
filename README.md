
# Retail Business Performance & Insights

## Project Overview

This project focuses on analyzing retail business performance using Python, SQL, and Power BI.

The objective is to transform raw retail sales data into meaningful business insights by analyzing sales trends, product profitability, regional performance, customer behavior, discount impact, and shipping performance.

The project includes data cleaning, exploratory data analysis, SQL-based business analysis, and an interactive Power BI dashboard.

## Tools & Technologies

- Python – Data Cleaning and Exploratory Data Analysis
- Pandas – Data Manipulation
- Matplotlib & Seaborn – Data Visualization
- MySQL – Business Data Analysis
- DBeaver – SQL Development
- Power BI – Interactive Dashboard
- Microsoft Excel – Source Dataset


## Project Objectives

1. Analyze overall retail sales and profitability.
2. Identify the highest and lowest performing products.
3. Evaluate sales and profit across different categories and sub-categories.
4. Compare business performance across geographical regions and states.
5. Analyze customer purchasing behavior and customer segments.
6. Understand the relationship between discounts and profitability.
7. Evaluate shipping modes and order-to-shipment performance.
8. Identify monthly and yearly sales trends.
9. Discover business improvement opportunities using data-driven insights.
10. Build an interactive Power BI dashboard to support business decision-making.


## Dataset Information

The project uses a retail Superstore dataset containing transactional sales information.

### Dataset Summary

| Metric | Value |
|---|---:|
| Total Records | 10,194 |
| Total Columns | 21 |
| Total Orders | 5,111 |
| Total Customers | 804 |
| Unique Products | 1,862 |
| Total Quantity Sold | 38,654 |

### Key Data Fields

- Order ID
- Order Date
- Ship Date
- Customer ID
- Customer Name
- Segment
- Country
- City
- State/Province
- Region
- Product ID
- Product Name
- Category
- Sub-Category
- Sales
- Quantity
- Discount
- Profit
- Ship Mode


## Project Workflow

The project was completed in the following stages:

### 1. Data Cleaning & Preparation – Python
- Loaded the original Superstore dataset.
- Inspected data types and missing values.
- Checked duplicate records.
- Prepared the cleaned dataset for analysis.
- Exported the processed data as CSV.

### 2. Exploratory Data Analysis – Python
- Analyzed sales and profit performance.
- Evaluated product and category performance.
- Studied customer purchasing behavior.
- Examined regional sales patterns.
- Investigated discount and shipping performance.
- Identified monthly and yearly sales trends.

### 3. Business Analysis – MySQL
- Created a retail analytics database.
- Imported the cleaned dataset.
- Developed SQL queries to answer business questions.
- Used aggregations, filtering, grouping, joins, and subqueries.
- Created analytical views for reporting.

### 4. Interactive Dashboard – Power BI
- Created DAX measures for business KPIs.
- Designed a six-page interactive dashboard.
- Added slicers for dynamic filtering.
- Visualized sales, profit, products, regions, customers, discounts, and shipping performance.


## Key Business Metrics

| KPI | Result |
|---|---:|
| Total Revenue | $2,326,534.35 |
| Total Profit | $292,296.81 |
| Total Orders | 5,111 |
| Total Customers | 804 |
| Total Products | 1,862 |
| Total Quantity Sold | 38,654 |
| Average Order Value | $455.20 |
| Profit Margin | 12.56% |



## Key Business Insights

### 1. Category Performance
- Technology generated the highest revenue of $839,893.28.
- Technology achieved a profit margin of 17.45%.
- Furniture had a significantly lower profit margin of 2.61%.

### 2. Regional Performance
- West was the highest revenue-generating region with $739,813.61.
- West also recorded the highest regional profit of $110,798.82.
- Central had the lowest regional profit margin at 7.92%.

### 3. Product Performance
- Canon imageCLASS 2200 Advanced Copier was the top profitable product.
- It generated $25,199.93 in profit.
- Cubify CubeX Double Head recorded the largest product loss of $8,879.97.

### 4. Customer Analysis
- Frequent customers represented 471 customers.
- Occasional customers represented 321 customers.
- One-time customers represented 12 customers.

### 5. Discount Analysis
- Higher discount levels were associated with weaker profitability.
- Discount levels of 70% and 80% recorded substantial negative profits.
- Discount strategies should be reviewed to protect profit margins.

### 6. Shipping Analysis
- Average order-to-shipment time was approximately 3.96 days.
- Same Day shipping had the shortest order-to-shipment time.
- Standard Class had the longest average order-to-shipment time.


## Business Recommendations

Based on the analysis, the following recommendations could help improve retail business performance.

### 1. Improve Furniture Profitability
Review pricing, product costs, and discount strategies for Furniture products to improve their low profit margin.

### 2. Optimize Discount Strategies
Review high-discount transactions, particularly discounts of 70% and 80%, to reduce unnecessary profit losses.

### 3. Focus on High-Performing Products
Maintain inventory availability and marketing support for profitable products such as Canon imageCLASS 2200 Advanced Copier.

### 4. Review Loss-Making Products
Investigate products with consistent negative profitability and consider renegotiating costs, adjusting prices, or reviewing their product strategy.

### 5. Improve Regional Performance
Study successful sales and profitability practices in the West region and identify opportunities to improve performance in the Central region.

### 6. Strengthen Customer Retention
Develop targeted campaigns and loyalty strategies to encourage occasional and one-time customers to purchase more frequently.

### 7. Review Shipping Performance
Evaluate shipping methods and operational processes to identify opportunities to reduce order-to-shipment time.


## Power BI Dashboard

An interactive six-page Power BI dashboard was developed to monitor retail business performance and support data-driven decision-making.

### Dashboard Pages

1. **Executive Overview** – Overall business KPIs and performance summary.
2. **Sales Performance** – Monthly and yearly sales trends and regional revenue.
3. **Product & Category Analysis** – Product profitability, top products, and category performance.
4. **Regional Performance** – State-level revenue, regional profit, and segment comparisons.
5. **Customer Analysis** – Customer distribution, top customers, and segment performance.
6. **Shipping & Discount Analysis** – Shipping performance and discount impact on profitability.

### Dashboard Features

- Interactive Year and Region filters.
- Dynamic KPI cards.
- Sales and profit trend analysis.
- Product and category comparisons.
- Customer segmentation analysis.
- Shipping and discount performance analysis.


### Dashboard Preview

#### 1. Executive Overview
![Executive Overview](06_Dashboard_Screenshots/01_Executive_Overview.png)

#### 2. Sales Performance
![Sales Performance](06_Dashboard_Screenshots/02_Sales_Performance.png)

#### 3. Product & Category Analysis
![Product & Category Analysis](06_Dashboard_Screenshots/03_Product_Category_Analysis.png)

#### 4. Regional Performance
![Regional Performance](06_Dashboard_Screenshots/04_Regional_Performance.png)

#### 5. Customer Analysis
![Customer Analysis](06_Dashboard_Screenshots/05_Customer_Analysis.png)

#### 6. Shipping & Discount Analysis
![Shipping & Discount Analysis](06_Dashboard_Screenshots/06_Shipping_Discount_Analysis.png)


## Project Structure

```text
Retail-Business-Performance-Analysis/
│
├── 01_Dataset/
├── 02_Python_Analysis/
├── 03_SQL_Analysis/
├── 04_Power_BI_Dashboard/
├── 05_Project_Reports/
├── 06_Dashboard_Screenshots/
└── README.md
```

## Skills Demonstrated

- Data Cleaning and Data Preparation
- Exploratory Data Analysis (EDA)
- Python Programming
- Data Manipulation using Pandas
- Data Visualization
- SQL Query Writing
- MySQL Database Management
- Business Intelligence
- DAX Measures and KPI Development
- Power BI Dashboard Development
- Customer and Product Analysis
- Business Performance Analysis
- Data-Driven Business Recommendations

## Data Quality & Limitations

- The dataset contains 10,194 records and 21 columns.
- A total of 596 records have future-dated Order Dates, ranging from November 22, 2026, to December 30, 2026.
- Future-dated records should be excluded or separately identified when reporting historical performance.
- Negative-profit transactions were retained because they represent valid business outcomes.
- Shipping analysis measures the number of days between Order Date and Ship Date. It does not measure actual delivery time because a delivery date is not available.
- Relationships between discounts and profitability are observational and should not be interpreted as proof of causation.


## Author

**Thushar Raj**

Aspiring Data Analyst | Python | SQL | Power BI | Excel

- GitHub: [thusharraj999](https://github.com/thusharraj999)

## Project Status

Completed – Python Analysis, MySQL Business Analysis, and Six-Page Power BI Dashboard.



## Conclusion

This project demonstrates an end-to-end retail business analytics workflow using Python, MySQL, and Power BI.

Through data cleaning, exploratory data analysis, SQL querying, and interactive dashboard development, the project transformed raw retail transaction data into actionable business insights.

The analysis identified key revenue drivers, profitable and loss-making products, regional performance differences, customer purchasing patterns, and the relationship between discount levels and profitability.

The findings highlight opportunities to improve product profitability, optimize discount strategies, strengthen customer retention, and enhance operational performance.

Overall, this project strengthened my practical skills in data analysis, SQL, business intelligence, data visualization, and data-driven decision-making.



