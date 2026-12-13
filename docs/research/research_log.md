# AgriPrice Rwanda – Research Summary

**Student:** Shyaka Ntaganda Yannick  
**Student ID:** 29834  
**Course:** INSY 8311 – Database Development with PL/SQL

## 1. Introduction

AgriPrice Rwanda is a proposed database-driven system for organizing historical agricultural and food prices in Rwanda. It will allow users to retrieve prices by product, market, and period, compare available prices across markets, and view historical changes. Oracle Database and PL/SQL will manage the data and business logic. Oracle APEX may be used for the interactive dashboard, depending on availability.

The project recognizes that Rwanda already has market-information services. Its academic focus is to demonstrate a structured Oracle database application using a suitable Rwanda-specific dataset.

## 2. Research sources

### 2.1 Rwanda E-Soko study – research paper

Bizimana, J.-C., Bessler, D. A., & Angerer, J. P. (2013). *Impact of market information system (E-Soko) on beans markets integration: Case of Rwanda*. Southern Agricultural Economics Association Annual Meeting. https://doi.org/10.22004/ag.econ.142734

The study examines E-Soko and bean-market integration in Rwanda. It is relevant because it provides local research on agricultural market information. It also cautions against assuming that access to price information automatically improves market outcomes.

### 2.2 Monthly food-price estimates – preferred dataset

Andrée, B. P. J. (2021). *Monthly food price estimates by product and market* [Data set]. World Bank Microdata Library. https://doi.org/10.48529/2ZH0-JF55

Dataset: https://microdata.worldbank.org/catalog/8668/study-description

The dataset provides monthly food-price estimates by product and market, including a Rwanda series. It is the preferred candidate because it offers historical information across multiple products and markets. Some values are estimated, so they must not be presented as direct observations or live prices. The actual file must be downloaded and inspected before database design is finalized.

### 2.3 Rwanda Rural Market Price Survey – alternative dataset

Jones, M. R., Kondylis, F., & Loeser, J. (2021). *Rwanda Rural Market Price Survey 2017–2020* [Data set]. World Bank Microdata Library. https://doi.org/10.48529/6646-3q77

Dataset: https://microdata.worldbank.org/catalog/3829

This survey contains historical price and product-availability information from selected rural markets. It may be an alternative, but access requires permission. It will only be used if access is granted and its terms are confirmed.

### 2.4 Existing system – Rwanda Food Price Monitor

International Food Policy Research Institute. (n.d.). *Rwanda Food Price Monitor*. Food Security Portal. https://ssa.foodsecurityportal.org/node/1833/

This service provides food-price information for Rwanda. Its existence means AgriPrice Rwanda should not claim to be the country's first market-price information system. The project will instead demonstrate its own Oracle database, PL/SQL operations, and interactive interface.

### 2.5 Government report

Ministry of Trade and Industry. (2025). *Trade and Industry Performance 2024*. Government of Rwanda. https://www.minicom.gov.rw/index.php?eID=dumpFile&f=122069&t=f&token=f451820e1e6382693cde98beebf3cbc785a8008b

The report includes prices for selected basic food commodities. It provides official context for food-price monitoring, but aggregated report figures are not a substitute for detailed market-level records.

### 2.6 Technical reference

Oracle. (2024). *Oracle Database PL/SQL Language Reference, 21c*. https://docs.oracle.com/en/database/oracle/oracle-database/21/lnpls/

Oracle's official documentation explains PL/SQL features such as procedures, functions, cursors, packages, triggers, collections, and exception handling. It will guide the system's database programming.

## 3. Research findings and project justification

The sources show that Rwanda already has food-price information initiatives and historical price data. They also show that price information should be presented carefully: historical estimates are not live quotations, and access to information does not guarantee better financial outcomes.

AgriPrice Rwanda will focus on organizing a selected Rwanda-specific dataset and providing:

- Price searches by product, market, and period.
- Comparisons of the same product across selected markets.
- Historical price-trend displays.
- Summaries such as minimum, maximum, and average prices where the data supports them.

The system will not guarantee profits, predict certain future prices, or claim to provide live prices unless a live data source is implemented.

## 4. Dataset and implementation plan

The World Bank monthly food-price estimates dataset is the preferred candidate. Before using it, the project will verify its downloadable files, columns, units, dates, market coverage, missing values, and distinction between observed and estimated values. Its version and required attribution will also be recorded.

The initial database may include:

- **MARKETS:** market names and available location details.
- **PRODUCTS:** product names and categories where supplied.
- **PRICE_RECORDS:** product, market, period, price, unit, currency, and source or estimate status where available.

Final tables and relationships will be determined after inspecting the actual dataset.

PL/SQL procedures and functions will support price retrieval and comparison. Cursors and collections will process records, packages will organize related routines, triggers will enforce selected rules, and exception handling will manage errors. An Oracle APEX dashboard may provide the interactive interface connected to the database.

## 5. Limitations

The preferred dataset may contain estimated rather than directly observed prices and may not cover every product or market in Rwanda. It represents historical monthly information, not necessarily current market prices. The alternative survey requires access permission. Final conclusions will depend on the downloaded data's quality, coverage, and definitions.

## References

Andrée, B. P. J. (2021). *Monthly food price estimates by product and market* [Data set]. World Bank Microdata Library. https://doi.org/10.48529/2ZH0-JF55

Bizimana, J.-C., Bessler, D. A., & Angerer, J. P. (2013). *Impact of market information system (E-Soko) on beans markets integration: Case of Rwanda*. Southern Agricultural Economics Association Annual Meeting. https://doi.org/10.22004/ag.econ.142734

International Food Policy Research Institute. (n.d.). *Rwanda Food Price Monitor*. Food Security Portal. https://ssa.foodsecurityportal.org/node/1833/

Jones, M. R., Kondylis, F., & Loeser, J. (2021). *Rwanda Rural Market Price Survey 2017–2020* [Data set]. World Bank Microdata Library. https://doi.org/10.48529/6646-3q77

Ministry of Trade and Industry. (2025). *Trade and Industry Performance 2024*. Government of Rwanda. https://www.minicom.gov.rw/index.php?eID=dumpFile&f=122069&t=f&token=f451820e1e6382693cde98beebf3cbc785a8008b

Oracle. (2024). *Oracle Database PL/SQL Language Reference, 21c*. https://docs.oracle.com/en/database/oracle/oracle-database/21/lnpls/
