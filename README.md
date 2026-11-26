#### Mama's Subs Data Analysis

An end to end SQL to BI data analysis project for a fictional sub sandwich shop called Mama's Subs. The aim was to analyse sales data, answer a set of mock key business. In answering the questions, this project has : identified key trends and built an interactive dashboard showing the main KPIs, sales patterns and product performance. As asked by the fictional client.



&#x20;Tools Used



\- SQL Server 

\- Power BI 

\- Excel

\- Power Query

\- DAX



Dataset - This project uses a CSV file containing made up sales data designed to replicate the type of transactional data a real business may typically store. The dataset includes order details, product information, quantities, prices, categories, sizes, dates and times of orders places, allowing the data to be analysed across different areas of the business.



###### Business Requirements

Mama’s Subs is a busy sub sandwich shop serving a variety of freshly made sandwiches to customers throughout the day. As the client, Mama’s Subs wanted to better understand sales performance, customer demand and product performance.



The main requirements were to:



1. Calculate key KPIs including revenue, total orders, average order value and total subs sold
2. Analyse daily and monthly order trends
3. Compare sales by sub category and size
4. Identify the top and bottom performing subs by revenue, quantity sold and total orders
5. Present the results in a clear Power BI dashboard for stakeholders



In order to best answer these questions this project was split into two parts:



Sales Overview

Mama's Subs Sales Overview - Page 1 - This part of the project contains Key KPIs, trends, a visualisation of sales via category or size of subs sold and an analysis of what the visualised data can indicate sales performance.



Product Performance

Mama's Subs Product Performance - Page 2 - This part of the project also contains the same key KPIs as the sales overview page, the visualisations of the top and bottom performing subs by revenue, quantity sold and total orders and an analysis of what the visualised data can indicate about customer demand.





SQL - was used to calculate the KPIs and analyse the sales data before connecting the data to Power BI. A documented version of the queries and outputs can also be found in the docs folder. 

Power BI - The dashboard was created in BI to answer the business questions given by the client. To showcase the main business performance presented in a way where it is  simple, easy to understand for stakeholders. Power Query was used to clean and transform the data where needed, while DAX was used to create calculated measures to support some of the business metrics and conditional formatting used throughout the dashboard.

Excel - was used to check on the data before loading the dataset up in SQL for querying.





Project Structure



mamas-subs-sales-analysis/

├── README.md

├── data/

├── sql/

├── dashboard/

└── docs/





&#x20;Project Note



This project was based on a guided data analysis project. Which I adapted the business context into Mama's Subs and used SQL and Power BI to complete the analysis and dashboard.

