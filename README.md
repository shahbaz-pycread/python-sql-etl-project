# 📊 Order Data Analysis – End-to-End SQL & Python Project  
*Kaggle → Python → Pandas → SQL Server*

This project demonstrates a complete end-to-end data analysis workflow using a real-world dataset. It covers data extraction from Kaggle, preprocessing using Python and Pandas, loading into Microsoft SQL Server, and performing business-focused analysis using SQL.

The goal of this project is to simulate how data analysts and data engineers work with external data sources, clean and prepare data, and answer real business questions using SQL.

---

## 🧰 Tech Stack
- Python  
- Pandas  
- Kaggle API  
- SQLAlchemy  
- pyodbc  
- Microsoft SQL Server  
- SQL Server Management Studio (SSMS)

---

## 🔁 Project Workflow

1. Dataset downloaded from Kaggle using Kaggle API  
2. Dataset extracted from ZIP format  
3. Data loaded into Pandas for:
   - Inspection  
   - Cleaning  
   - Transformation  
4. SQLAlchemy used to connect Python with SQL Server  
5. Cleaned data loaded into SQL Server  
6. SQL used for analytical queries and business insights  

This represents a complete **ETL (Extract, Transform, Load)** pipeline.

---

## 📈 Business Questions & Analysis Performed

The following analytical questions were answered using SQL:

### 1️⃣ Top 10 Highest Revenue Generating Products
- Identified products contributing the maximum revenue.
- Helps understand which products drive the most business value.

---

### 2️⃣ Top 5 Highest Selling Products in Each Region
- Used window functions (`DENSE_RANK`) to rank products region-wise.
- Provides insight into:
- Regional customer preferences  
- Local demand patterns  

---

### 3️⃣ Month-over-Month Sales Comparison (2022 vs 2023)
- Compared sales of each month between 2022 and 2023.
- Example:
- Jan 2022 vs Jan 2023  
- Feb 2022 vs Feb 2023  
- Helps identify:
- Seasonal trends  
- Growth patterns  
- Performance improvement or decline  

---

### 4️⃣ Highest Sales Month for Each Category
- Identified which month performed best for every product category.
- Useful for:
- Inventory planning  
- Marketing campaigns  
- Seasonal promotions  

---

### 5️⃣ Sub-Category with Highest Growth in 2023 vs 2022
- Identified the sub-category with maximum profit growth.
- Helps business focus on:
- Fast-growing segments  
- Investment and expansion strategy  

---

## 🧠 Challenges & Learnings

During this project, I faced multiple real-world issues such as:

- SQL Server connection failures from external tools  
- Broken connection and unrecoverable client driver errors  
- Performance issues during data loading  
- Configuration issues between DBeaver, ODBC driver, and SQL Server  

These were resolved by:
- Verifying SQL Server TCP/IP configuration  
- Ensuring correct ODBC driver installation  
- Testing queries directly in SSMS  
- Debugging network and port connectivity  

This experience gave me strong exposure to **production-level data pipeline troubleshooting**.

---

## 🏆 Why This Project is Valuable

This project showcases:

- End-to-end data pipeline design  
- Real-world dataset handling  
- Python + SQL Server integration  
- Advanced SQL (CTEs, window functions, ranking, aggregations)  
- Business-driven analytics  
- Debugging and system-level problem solving  

 ---

## 📌 Credit

This project is inspired by Ankit Bansal’s YouTube tutorial on end-to-end data analysis.  
The concepts of:
- Using Kaggle API  
- Handling ZIP datasets  

were learned from the tutorial.

However:
- The complete implementation was done independently  
- Microsoft SQL Server was used  
- SQL analysis was extended and customized  
- Real-world debugging and environment setup was performed  

This transformed a guided project into a **production-style learning project**.

---
