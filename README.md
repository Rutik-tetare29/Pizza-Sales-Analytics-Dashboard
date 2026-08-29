# 🍕 Pizza Sales Analytics Dashboard

> End-to-end **Data Analytics & Business Intelligence** project using **MySQL, Power BI, Power Query, and DAX** to analyze pizza sales performance and turn transactional data into actionable business insights.

---

## 📊 Dashboard Preview

### Main Dashboard

![Pizza Sales Main Dashboard](screenshots/main_dashboard.png)

### Best & Worst Sellers Dashboard

![Pizza Sales Best and Worst Sellers Dashboard](screenshots/best_worst_dashboard.png)

> **Note:** Keep the screenshot files inside the repository's `screenshots/` folder so GitHub can display them directly in this README.

---

## 📌 Project Overview

The **Pizza Sales Analytics Dashboard** analyzes transactional pizza-order data to provide a clear view of business performance, customer ordering patterns, sales mix, and product performance.

The project follows an end-to-end analytics workflow:

```text
Pizza Sales Dataset
        ↓
Data Import & Preparation
        ↓
MySQL
        ↓
SQL Analysis
        ↓
Validated Results
        ↓
Power Query
        ↓
DAX Measures
        ↓
Power BI Dashboard
        ↓
Business Insights
```

The solution is designed from a business perspective rather than focusing only on visual reporting. SQL is used to establish and validate the analytical results, while Power BI provides an interactive interface for exploring those results.

---

## 🎯 Business Objective

The primary objective is to evaluate pizza sales performance and answer key business questions such as:

- What is the total sales revenue?
- How many unique orders were placed?
- How many pizzas were sold?
- What is the average value of a customer order?
- How many pizzas are purchased per order?
- Which days and months generate the highest order volumes?
- Which pizza categories contribute most to sales?
- Which pizza sizes are most preferred?
- Which pizzas are the top performers?
- Which pizzas are underperforming?

---

## 🔎 Problem Statement

The business requires an analytical solution to understand its pizza sales performance at both a high level and a detailed product level.

The analysis focuses on:

1. Key Performance Indicators
2. Daily and monthly order trends
3. Percentage of sales by pizza category
4. Percentage of sales by pizza size
5. Total pizzas sold by pizza category
6. Top 5 pizzas by revenue, quantity, and total orders
7. Bottom 5 pizzas by revenue, quantity, and total orders

The final Power BI dashboard presents these analyses in an interactive two-page format.

---

## 📊 Dataset Overview

The project uses the **Pizza Sales** transaction dataset.

| Metric | Value |
|---|---:|
| Transaction Rows | **48,620** |
| Columns | **12** |
| Unique Orders | **21,350** |
| Total Pizzas Sold | **49,574** |
| Total Revenue | **817,860.05** |
| Data Period | **2015** |

### Data Structure

Each row represents a **pizza line item within an order**. Therefore, a single `order_id` can occur on multiple rows when an order contains multiple pizzas.

This distinction is important for accurate analysis:

```text
SUM(quantity)
        ↓
Total Pizzas Sold

COUNT(DISTINCT order_id)
        ↓
Total Orders
```

---

## 🧾 Data Dictionary

| Column | Description | Analytical Use |
|---|---|---|
| `pizza_id` | Pizza line-item identifier | Record identification |
| `order_id` | Unique order identifier | Order-level analysis |
| `pizza_name_id` | Pizza type identifier | Pizza identification |
| `quantity` | Number of pizzas sold | Quantity analysis |
| `order_date` | Date of order | Daily/monthly trends |
| `order_time` | Time of order | Time-based analysis |
| `unit_price` | Price per pizza | Pricing analysis |
| `total_price` | Total transaction value | Revenue analysis |
| `pizza_size` | Pizza size | Size analysis |
| `pizza_category` | Pizza category | Category analysis |
| `pizza_ingredients` | Ingredients of the pizza | Product information |
| `pizza_name` | Full pizza name | Product ranking |

---

# 🔑 Key Performance Indicators

The dashboard contains five primary KPIs.

| KPI | Definition | Result |
|---|---|---:|
| **Total Sales / Revenue** | `SUM(total_price)` | **817,860.05** |
| **Average Order Value** | Total Sales ÷ Total Orders | **38.31** |
| **Total Pizza Sold** | `SUM(quantity)` | **49,574** |
| **Total Orders** | Distinct count of `order_id` | **21,350** |
| **AVG Pizza Per Order** | Total Pizza Sold ÷ Total Orders | **2.32** |

The submitted Power BI dashboard displays these values using compact formats such as `813.61K`, `21K`, and `49K`.

---

# 🧮 DAX Measures Used

The following DAX expressions were used in the Power BI model.

### Total Sales

```DAX
Total Sales = SUM('pizza_data pizza_sales'[total_price])
```

### Total Orders

```DAX
Total Orders = DISTINCTCOUNT('pizza_data pizza_sales'[order_id])
```

### Total Pizza Sold

```DAX
Total Pizza Sold = SUM('pizza_data pizza_sales'[quantity])
```

### Average Order Value

```DAX
Avg Order Value = [Total Sales]/[Total Orders]
```

### Average Pizza Per Order

```DAX
AVG Pizza Per Order = [Total Pizza Sold]/[Total Orders]
```

### Order Day

```DAX
Order Day = UPPER(LEFT('pizza_data pizza_sales'[Day Name],3))
```

### Order Month

```DAX
Order Month = UPPER(LEFT('pizza_data pizza_sales'[Month Name],3))
```

### DAX Calculation Logic

```text
Total Sales
     ↓
Total Orders
     ↓
Average Order Value

Total Pizza Sold
     ↓
Total Orders
     ↓
Average Pizza Per Order
```

---

# 🗄️ SQL Analysis

SQL was used as the analytical foundation of the project.

## KPI Analysis

The SQL layer calculates:

- Total Revenue
- Average Order Value
- Total Pizzas Sold
- Total Orders
- Average Pizzas Per Order

## Trend Analysis

The SQL analysis identifies:

- Daily order trends by weekday
- Monthly order trends

## Sales Mix Analysis

The analysis evaluates:

- Percentage of sales by pizza category
- Percentage of sales by pizza size
- Total pizzas sold by pizza category

## Product Performance Analysis

The analysis identifies:

- Top 5 pizzas by revenue
- Top 5 pizzas by quantity
- Top 5 pizzas by total orders
- Bottom 5 pizzas by revenue
- Bottom 5 pizzas by quantity
- Bottom 5 pizzas by total orders

---

# 📈 Power BI Dashboard

The final dashboard contains **two pages**.

## Page 1 — Main Dashboard

![Main Dashboard](screenshots/main_dashboard.png)

### KPI Cards

- Total Sales
- Total Orders
- Average Order Value
- Total Pizza Sold
- Average Pizza Per Order

### Visual Analysis

- Daily Trend for Total Orders
- Monthly Trend for Total Orders
- % Sales by Pizza Category
- % Sales by Pizza Size
- Total Pizza Sold by Pizza Category

### Interactive Filters

- Pizza Category
- Date Range

### Insight Panels

- Busiest Days & Month
- Sales Performance

---

## Page 2 — Best & Worst Sellers

![Best and Worst Sellers](screenshots/best_worst_dashboard.png)

### Best Sellers

- Top 5 Pizza by Revenue
- Top 5 Pizza by Quantity
- Top 5 Pizza by Total Orders

### Worst Sellers

- Bottom 5 Pizza by Revenue
- Bottom 5 Pizza by Quantity
- Bottom 5 Pizza by Total Orders

This page is focused on product-level comparison and helps identify products that are driving sales as well as products that may require further investigation.

---

# 📊 Project Screenshots

The repository can include additional screenshots to document the analytical process.

### KPI Analysis

![KPI Analysis](screenshots/kpi_analysis.png)

### Order Trend Analysis

![Order Trends](screenshots/trends_analysis.png)

### Category & Size Analysis

![Category and Size Analysis](screenshots/category_size_analysis.png)

### Product Performance

![Product Performance](screenshots/product_performance.png)

### Insight Panels

![Business Insights](screenshots/business_insights.png)

---

# 🔍 Key Business Insights

## Overall Performance

- The dataset contains **21,350 unique orders** and **49,574 pizzas sold**.
- Total revenue from the SQL analysis is **817,860.05**.
- Average Order Value is approximately **38.31**.
- Customers purchase an average of **2.32 pizzas per order**.

## Order Trends

- **Friday** is the highest-order day in the final dashboard analysis.
- **Sunday** has the lowest order volume among the seven displayed weekdays.
- **July** is the highest-order month.
- **October** records the lowest order volume in the displayed monthly analysis.

## Category Performance

- **Classic** is the leading pizza category by sales contribution.
- Classic also records the highest pizza quantity sold among the analyzed categories.
- The four categories have relatively balanced sales contributions, with Classic maintaining the highest share.

## Size Performance

- **Large** pizzas dominate the sales mix.
- Large pizzas contribute approximately **45.9%** of total sales.
- Medium and Small are the next major contributors.
- XL and XXL represent only a small proportion of total sales.

## Best-Selling Products

- **The Thai Chicken Pizza** leads the revenue ranking in the final dashboard.
- **The Classic Deluxe Pizza** leads the quantity ranking.
- Classic Deluxe also leads the total-order ranking.
- Several products appear repeatedly across the Top 5 views, indicating strong overall demand.

## Worst-Selling Products

- **The Brie Carre Pizza** is the weakest performer across revenue, quantity, and total orders in the final dashboard.
- Other lower-performing products include Mediterranean, Italian Vegetables, Calabrese, and Spinach Supreme.
- Bottom-five results should be used as a basis for investigation rather than as an automatic removal decision.

---

# 💼 Business Value

The dashboard can help management:

- Monitor overall sales performance
- Identify high-demand products
- Understand customer size preferences
- Recognize stronger ordering periods
- Evaluate category performance
- Identify underperforming products
- Support menu and promotion decisions
- Plan inventory and staffing around demand patterns
- Compare different products using revenue, quantity, and order reach

---

# 🛠️ Technology Stack

| Technology | Purpose |
|---|---|
| **MySQL** | Data storage and SQL analysis |
| **Power BI** | Dashboard and visualization |
| **Power Query** | Data transformation and preparation |
| **DAX** | Measures and calculated fields |
| **CSV / Excel** | Source data |

---

# 🧠 Analytical Approach

### 1. Understand the Business Requirements

Translate stakeholder requirements into measurable KPIs, analytical queries, and dashboard visuals.

### 2. Prepare the Data

Import the transaction dataset and ensure key fields such as dates, prices, quantities, categories, sizes, and order identifiers are suitable for analysis.

### 3. Perform SQL Analysis

Use aggregation, grouping, filtering, sorting, distinct counts, and percentage calculations to derive validated results.

### 4. Build the Power BI Model

Load the data into Power BI and create supporting fields and DAX measures.

### 5. Design the Dashboard

Build KPI cards, trend analysis, sales-mix visuals, product rankings, filters, and insight panels.

### 6. Validate Results

Compare Power BI results against SQL calculations to confirm that the dashboard represents the underlying data correctly.

### 7. Generate Business Insights

Interpret the results from a business perspective and highlight findings that can support decision-making.

---

# ✅ Validation Strategy

SQL is used as the reference layer for checking Power BI calculations.

```text
SQL Query
   ↓
SQL Result
   ↓
Power BI / DAX Measure
   ↓
Dashboard Visual
   ↓
Validation
```

The validation process helps identify issues such as:

- Incorrect aggregation
- Duplicate order counting
- Incorrect date handling
- Incorrect DAX formulas
- Mismatched KPI values
- Misleading visual interpretations

---

# 📁 Repository Structure

```text
Pizza-Sales-Analytics/
│
├── data/
│   └── pizza_sales.csv
│
├── sql/
│   └── pizza_sales_analysis.sql
│
├── powerbi/
│   └── Pizza_Sales_Dashboard.pbix
│
├── screenshots/
│   ├── main_dashboard.png
│   ├── best_worst_dashboard.png
│   ├── kpi_analysis.png
│   ├── trends_analysis.png
│   ├── category_size_analysis.png
│   ├── product_performance.png
│   └── business_insights.png
│
├── documentation/
│   └── Pizza_Sales_Analytics_Project_Report.pdf
│
└── README.md
```

---

# ▶️ How to Run the Project

## 1. Clone the Repository

```bash
git clone https://github.com/Rutik-tetare29/Pizza-Sales-Analytics-Dashboard
cd Pizza-Sales-Analytics
```

## 2. Prepare the Database

Create the `pizza_sales` table in MySQL and import the source CSV dataset.

## 3. Run the SQL Analysis

Execute the SQL scripts from the `sql/` folder to reproduce the analytical results.

## 4. Open the Power BI Dashboard

Open:

```text
powerbi/Pizza_Sales_Dashboard.pbix
```

## 5. Refresh the Data

Refresh the Power BI model if the source data or database connection requires it.

## 6. Explore the Dashboard

Use the category and date filters, then navigate between the Main Dashboard and Best/Worst Sellers pages.

---

# 📚 Project Documentation

The complete project documentation covers:

- Project Overview
- Business Problem
- Objectives
- Requirements
- Dataset Description
- Data Preparation
- SQL Analysis
- KPI Calculations
- Trend Analysis
- Category & Size Analysis
- Best/Worst Seller Analysis
- Power BI Dashboard Design
- Business Insights
- Conclusion
- Future Scope

---

# 🚀 Future Enhancements

The project can be extended with:

- Profit and gross-margin analysis
- Hourly order analysis using `order_time`
- Sales forecasting
- Customer segmentation
- Promotion effectiveness analysis
- Product profitability analysis
- Customer feedback or rating analysis
- Automated dashboard refresh
- Advanced predictive analytics

---

# 📌 Project Outcome

The project demonstrates an end-to-end analytics workflow:

```text
Raw Transaction Data
        ↓
Data Preparation
        ↓
SQL Analysis
        ↓
DAX Measures
        ↓
Power BI Visualization
        ↓
Business Insights
```

The final solution combines **data preparation, SQL analysis, DAX calculations, interactive visualization, validation, and business interpretation** into one practical business intelligence project.

---

## 👤 Author

**Rutik Tetare**

**Data Analytics / Business Intelligence Project**

---

## ⭐ Project Summary

**Pizza Sales Analytics Dashboard** is a portfolio-ready data analytics project that demonstrates how transactional sales data can be transformed into validated KPIs, interactive Power BI dashboards, and practical business insights using **MySQL, Power Query, DAX, and Power BI**.
