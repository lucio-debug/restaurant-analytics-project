# Restaurant Analytics Project
An end-to-end data analytics project built with Python, PostgreSQL, Power BI, openAI, Tableau and SQL to analyze restaurant sales, customer behavior, delivery performance, and customer satisfaction.
This project demonstrates the complete data analysis workflow—from generating raw data, storing it in a relational database, querying with SQL, and building interactive business dashboards.
---
# Project Overview
This project answers important business questions such as:

- Which restaurant location generates the most revenue?
- Which meals sell the most?
- Which customers spend the most money?
- Which delivery method performs best?
- How satisfied are customers?
- Which customer tier is the most valuable?
- How do sales change over time?
---
# Technologies Used
- Python
- PostgreSQL
- SQL
- Power BI
- Tableau *(coming soon)*
- Git
- GitHub
- OpenAI API *(planned)*
#📂 Project Structure
```
restaurant-analytics-project/

│
├── data/
│   ├── restaurant_reviews.csv
│
├── sql/
│   ├── 01_basic_queries.sql
│   ├── 02_executive_dashboard.sql
│   ├── 03_sales_analysis.sql
│   ├── 04_customer_analysis.sql
│   ├── 05_location_analysis.sql
│   ├── 06_delivery_analysis.sql
│   ├── 07_review_analysis.sql
│   ├── 08_time_analysis.sql
│   ├── 09_advanced_sql.sql
│   └── 10_dashboard_queries.sql
│
├── powerbi/
│
├── app.py
├── crud.py
├── database.py
├── setup_database.py
├── generate_dataset.py
├── import_to_database.py
├── requirements.txt
├── .gitignore
└── README.md
```
# Dashboards
The project contains five interactive dashboards.
## Executive Dashboard
![Executive Dashboard](images/executive_dashboard.png)
Provides a quick overview of business performance.
Features:
- Total Revenue
- Total Orders
- Average Order Value
- Total Customers
- Total Meals Sold
- Revenue by Location
- Revenue by Meal Type
- Monthly Revenue Trend
- Customer Satisfaction
---

## Sales Dashboard
![Sales Dashboard](images/sales_dashboard.png)
Analyzes sales performance.
Includes:
- Revenue by Meal Type
- Revenue by Delivery Type
- Total Orders by Meal
- Average Revenue by Meal
- Sales Details Table
- Restaurant Location Filter
# Customer Dashboard
![Customer Dashboard](images/customer_dashboard.png)
Analyzes customer behavior.
Includes:
- Top Customers
- Customer Tier Distribution
- Total Orders
- Meals Ordered
- Total Spending
- Customer Tier Filter
# Location Dashboard
![Location Dashboard](images/location_dashboard.png)
Analyzes restaurant performance across different cities.
Includes:
- Revenue by Location
- Meals Sold by Location
- Orders by Delivery Type
- Average Rating by Location
- Orders by Location
# Review Dashboard
![Review Dashboard](images/review_dashboard.png)
Analyzes customer satisfaction.
Includes:
- Satisfaction Categories
- Average Rating by Location
- Average Rating by Meal Type
- Average Rating by Delivery Type
- Monthly Rating Trend
- Review Distribution
# 🗄 Database
The project uses PostgreSQL.
Main table:
restaurant_reviews
Contains fields such as:
- review_id
- customer_name
- meal_type
- rating
- restaurant_location
- delivery_type
- meal_amount
- number_ordered
- sum_meal_ordered
- review_text
- review_date
# 🚀 How to Run
## 1. Clone the repository
```bash
git clone https://github.com/lucio-debug/restaurant-analytics-project.git
```
---
## 2. Navigate into the project
```bash
cd restaurant-analytics-project
```
---

### 3. Install dependencies
```bash
pip install -r requirements.txt
```
## 4. Create a PostgreSQL database
Example:
```
restaurant_ai
```
## 5. Configure your database credentials
Create a '.env' file in the project root.
Example:
```
DB_HOST=localhost
DB_PORT=5433
DB_NAME=restaurant_ai
DB_USER=your_username
DB_PASSWORD=your_password
```
## 6. Create the database tables
```bash
python setup_database.py
```
## 7. Generate the dataset
```bash
python generate_dataset.py
```
## 8. Import data into PostgreSQL
```bash
python import_to_database.py
```
## 9. Execute SQL analysis
Run the SQL files inside the 'sql' folder using PostgreSQL or VS Code.
## 10. Open Power BI
Load the SQL views into Power BI to explore the dashboards.
---
## 📈 Skills Demonstrated
- Data Cleaning
- Data Generation
- SQL
- PostgreSQL
- CRUD Operations
- Database Design
- Business Analysis
- Data Visualization
- Dashboard Design
- Power BI
- Git
- GitHub
## 🔮 Future Improvements
- Tableau version of the dashboards
- OpenAI API integration for AI-powered business insights
- Interactive web dashboard
- Automated reporting
- Deployment to the cloud
## 📸 Project Preview
Power BI dashboard screenshots will be added here.
👤 Author
Lucio Ihuoma
GitHub:
https://github.com/lucio-debug
⭐ If you found this project useful
