# Olist E-Commerce Sales Dashboard (2017–2018)

![Dashboard](dashboard.png)

## Key Insights
- **Late deliveries hurt ratings:** late orders average **2.57★** vs **4.29★** for on-time orders.
- **São Paulo dominates:** SP has far more customers than any other state.
- **Credit card leads:** about **3 in 4** payments are made by credit card.

## Overview
Analysis of ~99K orders from Olist, a Brazilian e-commerce marketplace, to understand sales trends, customer locations, payments, sellers and delivery performance.

| KPI | Value |
|---|---|
| Total sales | R$ 13.59M |
| Total orders | 99K |
| Average order value | R$ 137.75 |
| Average review score | 4.09 / 5 |
| Late deliveries | 8.11% |

## Tools
- **MySQL**: loaded 8 tables and answered business questions in SQL (joins, GROUP BY, window functions like LAG)
- **Power BI**: data model, DAX measures, calculated columns, interactive dashboard with a Year slicer

## Files
- - [olist_ecommerce_dashboard.pbix](https://drive.google.com/file/d/16waiYRlY8wLi4FjtJHa3VQOI7kWWNKM1/view?usp=sharing): Power BI dashboard
- `olist_analysis.sql`: business questions answered in SQL
- `dashboard.png`: dashboard screenshot

## Data Notes
- Source: [Olist Brazilian E-Commerce dataset (Kaggle)](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)
- 2016 and Sep–Oct 2018 are incomplete, so they're excluded from the trend.
- Amounts are in Brazilian reals (R$). Total sales uses product price; payments also include freight.
