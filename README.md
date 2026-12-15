# Retail Sales Performance & Customer Insights

An end-to-end data analytics project focused on analyzing retail sales performance, customer purchasing behaviour, and business trends using Python, Pandas, and MySQL.

## Project Overview

This project analyzes the Online Retail II dataset to understand sales performance, identify customer purchasing patterns, and generate meaningful business insights.

The project covers data understanding, data cleaning, exploratory data analysis (EDA), customer analytics, and SQL-based business analysis.

## Project Objectives

- Analyze overall retail sales performance.
- Identify top-performing countries.
- Understand monthly and yearly sales trends.
- Analyze customer purchasing behaviour.
- Segment customers based on spending.
- Examine cancellations and negative-quantity transactions.

## Technology Stack

- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- MySQL
- MySQL Workbench
- SQLAlchemy
- Jupyter Notebook
- Git and GitHub

## Dataset

**Online Retail II Dataset**

Source: UCI Machine Learning Repository

https://archive.ics.uci.edu/dataset/502/online+retail+ii

The dataset contains retail transactions covering two periods: 2009–2010 and 2010–2011.

## Project Structure

```text
Retail_Sales_Analytics/
│
├── dataset/
├── notebooks/
│   ├── 01_Data_Understanding.ipynb
│   ├── 02_Data_Cleaning.ipynb
│   ├── 03_Exploratory_Data_Analysis.ipynb
│   ├── 04_Customer_Analytics.ipynb
│   └── 05_MySQL_Analysis.ipynb
│
├── reports/
├── sql/
│   ├── 01_sales_performance.sql
│   ├── 02_country_analysis.sql
│   ├── 03_product_analysis.sql
│   ├── 04_monthly_trends.sql
│   ├── 05_customer_analysis.sql
│   ├── 06_customer_segmentation.sql
│   └── 07_returns_cancellations.sql
│
├── .gitignore
└── README.md
```

## Project Workflow

### 1. Data Understanding
- Loaded and explored both dataset sheets.
- Examined data types, columns, and dataset structure.
- Identified missing values, duplicates, and unusual records.

### 2. Data Cleaning
- Removed duplicate records.
- Handled missing values and inconsistent data.
- Identified cancellations and negative quantities.
- Created revenue and date-related columns.
- Prepared cleaned datasets for analysis.

### 3. Exploratory Data Analysis
- Overall sales performance.
- Country-wise revenue analysis.
- Product revenue analysis.
- Monthly and yearly sales trends.
- Customer revenue analysis.
- Day-of-week sales patterns.

### 4. Customer Analytics
- Customer-level purchasing analysis.
- Recency, Frequency, and Monetary (RFM) analysis.
- Customer segmentation into Champions, Loyal, Potential, New, At Risk, and Lost.

### 5. SQL Analysis
Performed business-focused SQL analysis using MySQL:

1. Overall Sales Performance
2. Country-wise Sales Analysis
3. Product Performance Analysis
4. Monthly Sales Trends
5. Customer Behaviour Analysis
6. Customer Segmentation
7. Returns and Cancellation Analysis

## Reports

The `reports/` directory contains CSV outputs generated during exploratory data analysis and customer analytics.

## How to Run the Project

1. Clone this repository.
2. Download the Online Retail II dataset from the UCI repository.
3. Place the Excel dataset in the appropriate `dataset/` folder.
4. Install the required Python libraries.
5. Run the Jupyter notebooks in numerical order.
6. Set up the MySQL database and import the cleaned data.
7. Execute the SQL scripts using MySQL Workbench.

## Future Scope

- Optimize product-level SQL analysis.
- Develop additional customer behaviour metrics.
- Build an interactive analytics dashboard.
- Explore sales forecasting.

## Author

**Abhi Jain**

B.Tech – Artificial Intelligence & Robotics

Madhav Institute of Technology & Science, Gwalior