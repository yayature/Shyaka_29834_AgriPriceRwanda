
# AgriPrice Rwanda

## Project Overview

AgriPrice Rwanda is a database-driven agricultural market price analysis system designed to organize agricultural commodity price information and help users compare prices across markets and understand price changes over time.

The project will use Oracle Database and PL/SQL to manage agricultural market data, enforce business rules, and generate useful market insights.

## Student Information

- **Student Name:** Shyaka Ntaganda Yannick
- **Student ID:** 29834
- **Course:** Database Development with PL/SQL (INSY 8311)
- **Instructor:** Eric Maniraguha

## Problem Statement

Although agricultural market information sources exist in Rwanda, accessing, organizing, and comparing agricultural prices across different markets and time periods can still be challenging. Users may lack convenient tools to analyze price differences and historical changes, making informed market decisions more difficult.

AgriPrice Rwanda aims to address this problem by providing a centralized database system for storing, comparing, and analyzing agricultural market price information.

## Objectives

### Main Objective

To develop a database-driven agricultural market price analysis system that supports better market decisions through organized data, price comparison, and historical analysis.

### Specific Objectives

1. Store agricultural products, markets, and price records in an organized database.
2. Compare agricultural commodity prices across different markets.
3. Analyze historical price movements to identify increasing, decreasing, or stable trends.
4. Generate useful summaries and insights from agricultural price data.
5. Implement database business rules and data integrity using PL/SQL.

## Data Source

**Planned Dataset:** Rwanda Rural Market Price Survey (2017–2020)

**Source:** World Bank Microdata Library

**Dataset Link:** https://microdata.worldbank.org/

The dataset has been identified as a potential source of agricultural market price information. Access is currently pending. If access cannot be obtained, an alternative dataset or data collection method will be considered.

## Planned Database Tables

The database is expected to include the following main tables:

- **Districts:** Geographical districts where markets are located.
- **Markets:** Information about agricultural markets.
- **Product Categories:** Classifications of agricultural commodities.
- **Products:** Agricultural commodities whose prices are monitored.
- **Price Records:** Recorded commodity prices, dates, markets, and related information.

The final table structure and relationships will be established during the database design phase.

## Planned PL/SQL Features

The project will demonstrate:

- **Procedures:** Record and manage agricultural market price data.
- **Functions:** Calculate and return useful price comparisons and summaries.
- **Cursors:** Retrieve and analyze market price records.
- **Packages:** Organize related procedures and functions.
- **Triggers:** Enforce data integrity and automatically maintain relevant database actions.
- **Collections:** Process groups of price records efficiently.
- **Exception Handling:** Handle invalid inputs and database errors.
- **Auditing:** Monitor selected database operations where applicable.

## Innovation

### 1. Smart Market Comparison

Compare the prices of the same agricultural commodity across multiple markets to identify price differences.

### 2. Price Trend Indicator

Analyze historical prices to identify whether the price of a commodity is increasing, decreasing, or relatively stable over a selected period.

### 3. Interactive Analytics Dashboard

Provide a visual interface with summaries, market comparisons, filters, and price trends connected to the Oracle database.

**Planned Tool:** Oracle APEX (subject to availability and implementation feasibility).

The dashboard will complement the database by making information easier to view and explore, while the main business rules and data processing remain in PL/SQL.

## Expected Results

- A working Oracle relational database.
- Organized agricultural market price data.
- Market price comparison capabilities.
- Historical price analysis.
- PL/SQL procedures, functions, cursors, packages, triggers, collections, and exception handling.
- An interactive dashboard connected to the Oracle database.
- Documented implementation and demonstration of the project's innovations.

## Limitations

- Access to the proposed dataset is pending.
- The quality of analysis depends on the availability, completeness, and reliability of the price records.
- The system will analyze recorded data and will not guarantee future market prices or farmers' profits.

## Phase I – Business Process Modeling

**Selected business process:** Price Information Management. A price data collector submits a price record (product, market, price, date). The administrator reviews it and decides whether it is valid. Valid records are passed through the AgriPrice application and inserted into the Oracle database, where they become available for price comparison and analysis. Invalid records are rejected with a note and returned to the collector, who corrects and resubmits them. The process covers the CREATE, RETRIEVE, and UPDATE database operations.

**Modeling tool:** draw.io (diagrams.net), using swimlanes for the collector, administrator, AgriPrice application, and Oracle database.

**Published diagram link:** https://drive.google.com/file/d/1ejX70XpIyatNLGkKZwRrmcf-69ku4E0r/view?usp=sharing

## References

Research papers, reports, datasets, existing systems, and technical documentation are documented in `docs/research/research_log.md`.
