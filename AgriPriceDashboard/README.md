# AgriPrice Rwanda – Interactive Dashboard

## 1. Project Overview

AgriPrice Rwanda is an agricultural price information management system designed to help users access, monitor, and compare agricultural product prices across different markets in Rwanda.

As part of the project, we developed an interactive dashboard using Python and Streamlit. The dashboard connects directly to our Oracle database to retrieve agricultural market information and present it in an understandable and interactive way.

The dashboard aims to make agricultural price information easier to analyze and support better decision-making for farmers, traders, and other stakeholders in the agricultural sector.

## 2. Project Objectives

The dashboard aims to:

- Display important statistics about agricultural markets and products.
- Retrieve agricultural price records directly from the Oracle database.
- Present database information through interactive visualizations.
- Make it easier to understand and compare agricultural market information.
- Demonstrate how a Python application can integrate with an Oracle database.

## 3. Technologies Used

| Technology | Purpose |
|---|---|
| Oracle Database 21c | Stores agricultural market and price information. |
| Python | Dashboard development and database integration. |
| Streamlit | Creates the interactive web dashboard. |
| Pandas | Organizes and processes retrieved data. |
| Plotly | Provides interactive data visualizations. |
| python-oracledb | Connects Python to Oracle Database. |
| python-dotenv | Loads database configuration from environment variables. |
| Git and GitHub | Version control and project collaboration. |

## 4. Database Integration

The dashboard connects to our existing AgriPrice Rwanda Oracle database.

The connection uses Python's `oracledb` library and environment-based configuration to avoid exposing database credentials in the source code.

The application retrieves information from the following database tables:

- `MARKET` – Contains information about agricultural markets.
- `PRODUCT` – Stores agricultural product information.
- `PRODUCT_PRICE` – Contains agricultural product price records.

The database connection was successfully tested using our Oracle database account.

## 5. Dashboard Information

The dashboard retrieves and displays information from the Oracle database.

The current database statistics include:

| Indicator | Records |
|---|---:|
| Agricultural markets | 112 |
| Agricultural products | 13 |
| Product price records | 63,722 |

These figures represent the database statistics used during dashboard development and may change as the database is updated.

## 6. Project Structure

```text
dashboard/
│
├── app.py
├── config.py
├── requirements.txt
├── README.md
├── .env
├── .env.example
│
├── source/
│   └── dashboard_queries.sql
│
└── screenshots/
    └── dashboard screenshots