# Retail Sales Analytics – Sales Performance & Customer Insights

An end-to-end data analytics project focused on analyzing retail sales transactions, identifying sales trends, understanding customer purchasing behaviour, and segmenting customers using Python, MySQL, and SQL.

## Project Overview

This project analyzes the **Online Retail II dataset (2009–2011)** from the UCI Machine Learning Repository.

The objective is to transform raw retail transaction data into meaningful business insights through data cleaning, exploratory data analysis (EDA), SQL-based analysis, and customer segmentation.

The project explores sales performance across countries, products, time periods, and customers. It also applies RFM (Recency, Frequency, Monetary) analysis to identify different customer groups and understand their purchasing behaviour.

## Project Objectives

- Analyze overall retail sales performance.
- Identify top-performing countries and products.
- Understand monthly, yearly, and weekday sales trends.
- Analyze customer purchasing behaviour and spending patterns.
- Perform customer segmentation using RFM analysis.
- Investigate cancelled transactions and negative-quantity records.
- Generate reports and visualizations to support business decisions.

## Technology Stack

| Category | Tools |
|---|---|
| Programming Language | Python |
| Data Manipulation | Pandas, NumPy |
| Data Visualization | Matplotlib, Seaborn |
| Database | MySQL |
| Query Language | SQL |
| Database Connectivity | SQLAlchemy |
| Development Environment | Jupyter Notebook, VS Code |
| Database Interface | MySQL Workbench |
| Version Control | Git, GitHub |

## Dataset

**Dataset:** Online Retail II

**Source:** UCI Machine Learning Repository

**Link:** https://archive.ics.uci.edu/dataset/502/online+retail+ii

The dataset contains retail transaction records covering two periods:

- Year 2009–2010
- Year 2010–2011

It includes information such as:

- Invoice number
- Stock code
- Product description
- Quantity purchased
- Invoice date
- Unit price
- Customer ID
- Country

The original dataset contains **1,067,371 transaction records**.

The original dataset and generated cleaned CSV files are not included in this GitHub repository because of their file sizes. Follow the instructions in the How to Run section to download the dataset.

## Project Structure

```text
Retail-Sales-Analytics/
│
├── .github/
│
├── dataset/
│   └── (Download dataset separately)
│
├── notebooks/
│   ├── 01_Data_Understanding.ipynb
│   ├── 02_Data_Cleaning.ipynb
│   ├── 03_Exploratory_Data_Analysis.ipynb
│   ├── 04_Customer_Analytics.ipynb
│   └── 05_MySQL_Analysis.ipynb
│
├── reports/
│   ├── country_revenue.csv
│   ├── product_revenue.csv
│   ├── monthly_revenue.csv
│   ├── yearly_revenue.csv
│   ├── customer_revenue.csv
│   ├── weekday_revenue.csv
│   ├── customer_rfm_analysis.csv
│   └── customer_segment_analysis.csv
│
├── screenshots/
│   ├── country_revenue_top10.png
│   ├── monthly_revenue_trend.png
│   ├── product_revenue_top10.png
│   ├── top_customers_revenue.png
│   ├── weekday_revenue.png
│   └── yearly_revenue_comparison.png
│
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

- Loaded both sheets from the original Excel workbook.
- Combined the two periods into one dataset.
- Examined the dataset structure, columns, data types, and statistical summaries.
- Identified missing values, duplicate records, cancelled invoices, negative quantities, and invalid prices.

### 2. Data Cleaning and Preprocessing

The original dataset contained **1,067,371 records**.

The following preprocessing operations were performed:

- Removed 34,335 exact duplicate records.
- Converted invoice dates into datetime format.
- Standardized column names and data types.
- Handled missing Customer IDs while preserving unidentified customer transactions in the sales dataset.
- Identified cancelled transactions and negative-quantity records using flags.
- Identified administrative stock codes.
- Calculated revenue using Quantity × Price.
- Extracted year, month, order month, and day of the week.

Two datasets were prepared:

| Dataset | Records | Purpose |
|---|---:|---|
| All Transactions | 1,033,036 | Retains different transaction types for investigation |
| Cleaned Sales | 1,003,483 | Used for sales performance and customer analysis |

The cleaned sales dataset excludes cancelled transactions, non-positive quantities, non-positive prices, missing product descriptions, and identified administrative stock codes.

Missing Customer IDs are retained in the cleaned sales dataset. Customer-level analysis uses records with identified Customer IDs.

### 3. Exploratory Data Analysis (EDA)

EDA was performed using Pandas, Matplotlib, and Seaborn.

The analysis includes:

- Overall sales performance.
- Country-wise revenue analysis.
- Top products by revenue.
- Monthly revenue trends.
- Yearly revenue comparison.
- Weekday sales analysis.
- Top customers by revenue.
- Average Order Value (AOV).
- Country-wise revenue contribution.

### 4. Customer Analytics and RFM Segmentation

Customer behaviour was analyzed using three RFM metrics:

| Metric | Meaning |
|---|---|
| Recency | How recently a customer made a purchase |
| Frequency | How frequently a customer placed orders |
| Monetary | How much a customer spent |

Customers were assigned RFM scores and grouped into six segments:

- Champions
- Loyal
- Potential
- New
- At Risk
- Lost

These segments help understand customer value, purchasing activity, and potential retention opportunities.

The segmentation rules are based on the scoring approach implemented in this project.

### 5. SQL Analysis Using MySQL

The cleaned datasets were imported into MySQL using SQLAlchemy.

Two database tables were created:

- `retail_sales`
- `retail_all_transactions`

SQL scripts cover the following business analysis areas:

1. Overall sales performance.
2. Country-wise sales analysis.
3. Product performance analysis.
4. Monthly sales trends.
5. Customer purchasing behaviour.
6. Customer segmentation based on spending.
7. Returns and cancellations investigation.

SQL concepts used include:

- SELECT, WHERE, ORDER BY
- GROUP BY and HAVING
- Aggregate functions
- CASE statements
- Conditional aggregation
- COUNT DISTINCT
- Subqueries and data filtering

The individual SQL scripts are available in the `sql/` directory.

## Data Visualizations

The following visualizations were created during Exploratory Data Analysis to understand retail sales patterns and customer purchasing behaviour.

### 1. Country-wise Revenue Analysis

![Country-wise Revenue](screenshots/country_revenue_top10.png)

### 2. Product Revenue Analysis

![Top Products by Revenue](screenshots/product_revenue_top10.png)

### 3. Monthly Revenue Trends

![Monthly Revenue Trend](screenshots/monthly_revenue_trend.png)

### 4. Yearly Revenue Comparison

![Yearly Revenue Comparison](screenshots/yearly_revenue_comparison.png)

### 5. Weekday Revenue Analysis

![Weekday Revenue](screenshots/weekday_revenue.png)

### 6. Top Customers by Revenue

![Top Customers Revenue](screenshots/top_customers_revenue.png)

## Key Business Insights

The analysis produced the following findings:

- The United Kingdom represents the dominant market in the country-wise revenue analysis.
- Sales performance was examined across products, countries, months, years, and weekdays.
- Customer spending and order frequency were analyzed to identify high-value customers.
- RFM analysis identified six customer segments, providing a basis for customer retention and engagement strategies.

### RFM Customer Segmentation Results

The customer analysis identified **5,861 customers** with available Customer IDs.

| Customer Segment | Number of Customers |
|---|---:|
| Champions | 1,807 |
| At Risk | 887 |
| Lost | 2,043 |
| Potential | 798 |
| Loyal | 236 |
| New | 90 |
| **Total** | **5,861** |

Additional findings:

- Total revenue from identified customers: **£17,073,476.18**
- Champions generated approximately **£12.95 million** in revenue.
- The Champions segment had an average recency of approximately 29 days.
- The Lost segment contained the largest number of customers.

*Note: Customer segmentation is based on the project's RFM scoring and custom segment definitions. Customer-level analysis excludes transactions without a Customer ID.*

## Reports

The `reports/` directory contains exported CSV reports generated during the analysis.

| Report | Description |
|---|---|
| country_revenue.csv | Country-wise revenue analysis |
| product_revenue.csv | Product-wise revenue analysis |
| monthly_revenue.csv | Monthly revenue trends |
| yearly_revenue.csv | Yearly sales comparison |
| customer_revenue.csv | Customer-wise revenue |
| weekday_revenue.csv | Weekday sales analysis |
| customer_rfm_analysis.csv | Customer-level RFM metrics and scores |
| customer_segment_analysis.csv | Summary of customer segments |

## How to Run the Project

### 1. Clone the Repository

```bash
git clone https://github.com/Abhijain-tech/Retail-Sales-Analytics.git
```

```bash
cd Retail-Sales-Analytics
```

### 2. Download the Dataset

Download the Online Retail II dataset from:

https://archive.ics.uci.edu/dataset/502/online+retail+ii

Extract the Excel workbook and place it in the following location:

```text
dataset/online_retail_ii/online_retail_II.xlsx
```

### 3. Install Required Libraries

```bash
pip install pandas numpy matplotlib seaborn openpyxl sqlalchemy pymysql jupyter
```

### 4. Run the Jupyter Notebooks

Open Jupyter Notebook:

```bash
jupyter notebook
```

Execute the notebooks in the following order:

1. `01_Data_Understanding.ipynb`
2. `02_Data_Cleaning.ipynb`
3. `03_Exploratory_Data_Analysis.ipynb`
4. `04_Customer_Analytics.ipynb`
5. `05_MySQL_Analysis.ipynb`

The notebooks use relative paths, so run them from the project structure shown above.

### 5. MySQL Setup

- Install and start MySQL Server.
- Create a database named `retail_sales_analysis`.
- Configure your own MySQL credentials in the database connection code.
- Use the data import workflow to load the generated cleaned CSV files into MySQL.
- Execute the SQL scripts from the `sql/` directory using MySQL Workbench.

Do not commit database passwords or other credentials to GitHub.

## Future Scope

- Develop an interactive sales analytics dashboard.
- Perform sales forecasting using time-series analysis.
- Build customer churn prediction models.
- Explore market basket analysis and product associations.
- Extend customer segmentation with additional behavioural features.

## Author

**Abhi Jain**

B.Tech – Artificial Intelligence & Robotics

Madhav Institute of Technology & Science (MITS), Gwalior

GitHub: https://github.com/Abhijain-tech

---

**If you find this project useful, feel free to explore the notebooks, SQL scripts, and reports.**