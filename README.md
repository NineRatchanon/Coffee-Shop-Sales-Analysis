# Coffee-Shop-Sales-Analysis
Analyzing coffee shop sales using SQLite (CTEs, Window Functions) to uncover monthly MoM trends, top 3 products per store, peak hours, and store performance.
# Coffee Shop Sales Analysis (SQLite)

## 📌 Project Overview
This project analyzes retail coffee shop sales data using **SQLite** to uncover actionable business insights regarding store performance, customer behavior, product popularity, and monthly revenue trends. 

**Tools & Skills Used:**
* **Database:** SQLite
* **SQL Techniques:** Star Schema Joins, CTEs (`WITH`), Window Functions (`ROW_NUMBER()`, `LAG()`), Subqueries, and Data Cleaning (`CAST`, `SUBSTR`, `INSTR`).

---

## 🗂️ Data Structure (Schema)
The dataset follows a **Star Schema** design consisting of 3 tables:
* `transactions` — Individual sales records (dates, times, quantities, foreign keys)
* `products` — Product details (categories, unit prices, product names)
* `stores` — Store location information

*Note on Data Cleaning:* The `transaction_date` column was stored in `D/M/YYYY` text format. I used nested `SUBSTR`, `INSTR`, and `CAST` functions to accurately extract the month value between the delimiters and sort months numerically.

---

## 🔍 Business Questions & Queries
Here are the 5 core analyses included in this repository:

1. **Store Performance & AOV** (`AOv.sql`)
   * Evaluates total revenue, total transactions, and Average Order Value (AOV) by store location.
2. **Product Category % Share** (`Category.sql`)
   * Calculates each product category's percentage contribution to total revenue.
3. **Peak Hours Analysis** (`Peak Hours.sql`)
   * Identifies the busiest transaction hours across store locations to optimize staffing and inventory.
4. **Top 3 Products per Store** (`Top3productsSales.sql`)
   * Uses **CTEs** and **`ROW_NUMBER() OVER (PARTITION BY ...)`** to rank the best-selling products within each store.
5. **Monthly Sales Trend & MoM Growth %** (`MonthlySales.sql`)
   * Tracks monthly revenue and calculates Month-over-Month (MoM) growth percentage using **CTEs** and **`LAG()`**.

---

## 💡 Key Insights & Recommendations
* **Best Performing Store:** `[ชื่อสาขาที่ขายดีที่สุด]` generated the highest revenue with an AOV of `[ตัวเลข AOV]`.
* **Top Revenue Category:** `[ชื่อหมวดหมู่]` accounted for `[เปอร์เซ็นต์]%` of total sales.
* **Peak Hours:** Most stores experience peak traffic between `[ช่วงเวลา เช่น 8:00 AM - 10:00 AM]`.
* **MoM Growth Trend:** Sales showed the strongest growth in `[ชื่อเดือน]` with a `[ตัวเลข]%` increase compared to the previous month.
* **Business Recommendation:** Focus staff scheduling during peak hours and promote top-performing items to maximize revenue.
