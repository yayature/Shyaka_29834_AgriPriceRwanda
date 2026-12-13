# Dataset Card – AgriPrice Rwanda

## 1. Dataset Information

| Item | Description |
|---|---|
| Dataset name | Monthly food price estimates by product and market |
| Project name | AgriPrice Rwanda |
| Country | Rwanda |
| Data source | World Bank Microdata Library |
| Dataset version | 2026-11-17 |
| Date downloaded | 2026-11-17 |
| File format | CSV |
| File size | Approximately 30.23 MB |
| Number of records | 26,768 |
| Number of columns | 116 |
| Number of missing cells | 303,557(approximately 9.78% of all cells) |
| Missing latitude/longitude pairs | 239 (belongs to Market Average)|
| Distinct market labels | 112 |
| Time coverage | January 2007 – November 2026 |
| Currency | Rwandan Franc (RWF) |

## 2. Dataset Source

**Source:** World Bank Microdata Library

**Dataset link:** https://microdata.worldbank.org/catalog/8668

**Data dictionary:** https://microdata.worldbank.org/catalog/8668/data-dictionary

**Dataset DOI:** https://doi.org/10.48529/2ZH0-JF55

**Producer:** Bo Pieter Johannes Andrée.

## 3. Licence

The dataset is made available through the World Bank Microdata Library.

The data may be reused subject to the World Bank's access policy and terms of use. Proper attribution to the original dataset and its producer must be provided. Reuse must not imply that the World Bank endorses this project.

## 4. Dataset Description

The dataset provides monthly food price estimates for different food products and market locations in Rwanda.

It includes geographical information, dates, food product prices, and other price-related estimates. The dataset uses modelling methods to estimate some missing price information.

The dataset covers five geographical areas:
- Northern Province
- Eastern Province
- Western Province
- Southern Province
- Kigali City

It also contains a `Market Average` aggregate entry.

There are 111 physical markets and one aggregate entry, giving 112 distinct market labels in the file.

## 5. Main Variables

The dataset contains information such as:

- Country and administrative location.
- Market name and geographical coordinates.
- Market identifier.
- Price date, year, and month.
- Currency.
- Food product prices, including bananas, beans, maize, rice, cassava, and potatoes.
- Open, High, Low, and Close price estimates.
- Inflation and trust-related estimates.

## 6. Data Quality Assessment

An initial assessment was performed on the original CSV file to identify missing values, duplicates, date problems, spelling inconsistencies, and data type issues.

| Data quality check | Result |
|---|---:|
| Total missing cells | 303,557 |
| Missing dates | 0 |
| Invalid dates | 0 |
| Exact duplicate records | 0 |
| Duplicate market/date combinations | 0 |
| Basic spelling or spacing variations detected | 0 |
| Price-related columns stored as text | 0 |
| Missing latitude/longitude pairs | 239 |

The 239 records with missing geographical coordinates belong to the `Market Average` aggregate entries rather than physical market locations.

All 97 price-related columns were found to contain numeric values. The spelling and spacing check was a basic consistency check and does not establish that all geographical names are officially standardized.

The missing values will be investigated further during the data-cleaning stage. No cleaning or modification has been performed on the original raw dataset.

## 7. What One Record Represents

One record represents the monthly price information for a particular market or aggregate location in Rwanda on a particular date.

Each record contains information about the location, date, currency, and available food price information for that market and month.

## 8. Data Privacy

The dataset contains market-level information, geographical details, dates, and food price estimates.

During the initial inspection, no direct personal identifiers, such as individual names, telephone numbers, or personal identification numbers, were identified.

## 9. Raw Data Preservation

The original downloaded CSV file is stored in:

`data/raw/`

The raw dataset is preserved in its original form without cleaning or modifying its values. It will be used as the source for data quality assessment, normalization, database design, and subsequent processing.

## 10. Dataset Citation

Andrée, B. P. J. (2021). *Monthly food price estimates by product and market (Version 2026-11-17).* RWA_2021_RTFP_v02_M. Washington, DC: World Bank Microdata Library.

https://doi.org/10.48529/2ZH0-JF55