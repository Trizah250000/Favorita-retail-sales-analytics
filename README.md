# Retail Sales Performance, Promotion & Demand Forecasting Analytics

An end-to-end retail analytics project exploring sales performance, product demand, store performance, promotional activity, and demand forecasting using **Python, MySQL, and Power BI**.

## Project Overview

This project analyzes historical retail sales data from **Corporación Favorita**, an Ecuadorian grocery retailer.

The objective is to transform raw retail data into meaningful business insights by examining sales patterns across product families, stores, time periods, promotions, and holidays. It also explores historical demand forecasting using machine learning techniques.

The project follows an end-to-end analytics workflow, covering data inspection, cleaning, exploratory data analysis, SQL-based business analysis, forecasting, and interactive dashboard development.

## Dataset

**Source:** [Store Sales – Time Series Forecasting (Kaggle)](https://www.kaggle.com/competitions/store-sales-time-series-forecasting/data)

The dataset contains historical grocery sales records from January 1, 2013, to August 15, 2017.

| Dataset | Description |
|---|---|
| Sales | Daily sales by store and product family |
| Stores | Store location, type, and cluster information |
| Transactions | Daily transaction counts by store |
| Holidays | Holiday and event information |
| Oil | Historical daily oil prices |

**Dataset size:** 
- 3,000,888 sales records
- 54 retail stores
- 33 product families
- Five cleaned datasets

**Important:** Sales represent units sold, not revenue or profit. Promotional activity is measured by the number of items on promotion, not discount percentages. The dataset does not contain individual customer identifiers.

## Tools & Technologies

- **Python:** Data cleaning, exploratory analysis, and forecasting.
- **Pandas & NumPy:** Data manipulation and numerical analysis.
- **Matplotlib & Seaborn:** Data visualization.
- **Scikit-learn:** Machine learning and model evaluation.
- **Google Colab:** Python development.
- **MySQL:** Database management and business analysis using SQL.
- **Power BI:** Interactive dashboard development.
- **Git & GitHub:** Version control and project documentation.

## Project Workflow

### 1. Data Inspection & Preparation

- Examined dataset structures, dimensions, and data types.
- Identified missing values and potential inconsistencies.
- Prepared and standardized the datasets for analysis.
- Addressed missing oil price observations while retaining an indicator of originally missing values.

### 2. Exploratory Data Analysis

Investigated historical sales patterns across:
- Product families.
- Retail stores and store types.
- Monthly and yearly periods.
- Promotional and non-promotional records.
- Holiday and non-holiday dates.
- Days of the week.

### 3. SQL Business Analysis

Imported the cleaned datasets into a MySQL database and used SQL queries to examine overall performance, product rankings, store comparisons, transaction activity, promotional patterns, and calendar-related sales trends.

### 4. Demand Forecasting

Developed and evaluated a Random Forest regression model against baseline forecasting approaches.

Model performance was assessed using Weighted Absolute Percentage Error (WAPE) and rolling-origin backtesting.

**Forecasting results:**

| Evaluation | Result |
|---|---:|
| Random Forest validation WAPE | 6.40% |
| Average rolling backtest WAPE | 9.26% |
| Rolling windows outperforming baselines | 10 out of 12 |

Lower WAPE values indicate lower prediction error.

### 5. Power BI Dashboard

Developed an interactive four-page dashboard to communicate the findings.

## Key Business Insights

### Overall Performance

| Metric | Result |
|---|---:|
| Total sales records | 3,000,888 |
| Total units sold | 1.07 billion |
| Average sales per record | 357.78 units |
| Retail stores | 54 |
| Product families | 33 |

### Product Performance

The highest-performing product families were:

| Product Family | Units Sold |
|---|---:|
| Grocery I | 343.46 million |
| Beverages | 216.95 million |
| Produce | 122.70 million |
| Cleaning | 97.52 million |
| Dairy | 64.49 million |

Grocery I and Beverages together contributed approximately 52% of total sales volume.

### Store Performance

The highest-performing stores by total units sold included:

- Store 44: 62.09 million units.
- Store 45: 54.50 million units.
- Store 47: 50.95 million units.
- Store 3: 50.48 million units.

Store 52 recorded the lowest total sales volume, at approximately 2.70 million units.

### Promotional Activity

Records associated with promotional activity had an average sales volume of approximately 1,137.69 units, compared with 158.25 units for records without promotional activity.

This is a descriptive association, not evidence that promotions caused higher sales.

### Holiday Performance

Average daily sales were approximately:
- 694,431 units on holiday dates.
- 627,548 units on non-holiday dates.

Holiday dates recorded approximately 10.7% higher average daily sales.

These comparisons are descriptive and do not establish causation.

## Power BI Dashboard

The final report contains four interactive pages:

| Dashboard Page | Focus |
|---|---|
| Executive Overview | Overall sales performance, trends, and key performance indicators |
| Product Performance | Product family rankings and sales trends |
| Store Performance | Store comparisons, transactions, and store type analysis |
| Promotions & Demand | Promotional activity, holidays, oil prices, and demand patterns |

The dashboard includes filters for relevant dimensions such as year, month, product family, city, state, store type, and cluster.

### Dashboard Previews

[Download the Power BI Dashboard](https://drive.google.com/file/d/1dGH-H66uFq76hflUpfyOaqErcmeNx4YF/view?usp=sharing)

Dashboard screenshots are available in the `reports/` folder.



## Repository Structure

```text
favorita-retail-sales-analytics/
│
├── notebooks/
│   ├── 01_Favorita_Data_Inspection.ipynb
│   ├── 02_Favorita_Data_Cleaning_Preparation.ipynb
│   ├── 03_Favorita_Exploratory_Data_Analysis.ipynb
│   └── 04_Favorita_Demand_Forecasting.ipynb
│
├── sql/
│   ├── 01_Database_Setup.sql
│   ├── 02_Data_Exploration.sql
│   ├── 03_Sales_Performance_Analysis.sql
│   └── 04_Business_Insights.sql
│
├── dashboard/
│   └── Favorita_Retail_Sales_Analytics.pbix
│
├── reports/
│   ├── executive_overview.png
│   ├── product_performance.png
│   ├── store_performance.png
│   └── promotions_demand.png
│
└── README.md
```

*Note: Large raw and cleaned datasets are not included in the repository. The original data can be accessed through the Kaggle competition linked above.*

## Limitations

- Sales are measured in units rather than monetary revenue or profit.
- Individual customer-level analysis is not possible because customer identifiers are unavailable.
- Promotional comparisons are descriptive and do not establish causal effects.
- Store comparisons based on total sales do not account for differences in store size or customer traffic.
- Oil price comparisons do not establish causal relationships with retail demand.
- The 2017 dataset covers only January 1 to August 15.
- Forecasting performance reflects historical validation and backtesting; future performance may vary.

## Conclusion

This project demonstrates how Python, SQL, machine learning, and Power BI can be combined to transform large retail datasets into actionable business insights.

Through historical sales analysis, product and store comparisons, promotional analysis, and demand forecasting, the project explores how data analytics can support retail performance monitoring and business decision-making.

---

## Author

**Trizah Alma**  
BSc Data Science & Analytics | USIU-Africa

[GitHub Profile](https://github.com/Trizah250000) | [Project Repository](https://github.com/Trizah250000/Favorita-retail-sales-analytics)
