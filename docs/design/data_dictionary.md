# AgriPrice Rwanda – Data Dictionary and Raw Field Mapping

## 1. Purpose

This document describes the logical database structure for the AgriPrice Rwanda project. It maps all 116 columns from the original food price dataset to the proposed database tables or explains how they will be treated.

The data dictionary identifies the entities, attributes, primary keys, foreign keys, relationships, and transformations required when preparing the data for database implementation.

The original CSV file remains unchanged. Data cleaning and type conversion will be performed during the data-cleaning phase.

## 2. Proposed Database Entities

The proposed logical database contains the following seven entities:

| Entity | Description |
|---|---|
| PROVINCE | Stores Rwanda's administrative provinces. |
| DISTRICT | Stores district information belonging to provinces. |
| MARKET | Stores market names, geographical identifiers, and coordinates. |
| PRODUCT | Stores agricultural product names, units, and index weights. |
| MARKET_PRICE_RECORD | Stores the date and general information associated with a market's price record. |
| PRODUCT_PRICE | Stores the price measurements for each product in a market price record. |
| FOOD_PRICE_INDEX | Stores the food price index measurements for a market price record. |

**Note:** `Market Average` represents an aggregate location rather than a physical market. It must be distinguished from physical markets in the logical design. Similarly, `Administrative unit not available` must not be treated as an actual district.

The dataset covers Rwanda only. Therefore, country information (`ISO3` and `country`) is treated as project-level context rather than stored in a separate COUNTRY table.

The `components` field contains product names, units, and index weights. This information is represented through the PRODUCT entity because each product has one corresponding unit and index weight in the dataset.

## 3. Raw Dataset Field Mapping

The original CSV contains 116 columns. Each field is mapped below to its proposed destination or explained where it is not stored separately.

### 3.1 Country, Administrative and Market Information

| No. | Raw CSV field | Target table | Target column | Description / treatment |
|---:|---|---|---|---|
| 1 | ISO3 | Project context | Not stored separately | Country identifier. The dataset covers Rwanda only. |
| 2 | country | Project context | Not stored separately | Country name. The dataset covers Rwanda only. |
| 3 | adm1_name | PROVINCE | province_name | First-level administrative area. |
| 4 | adm2_name | DISTRICT | district_name | Second-level administrative area. Only valid district names are stored as DISTRICT records. The value `Administrative unit not available` is not treated as an actual district. |
| 5 | mkt_name | MARKET | market_name | Market name or aggregate location label. |
| 6 | lat | MARKET | latitude | Geographic latitude. Missing for aggregate records. |
| 7 | lon | MARKET | longitude | Geographic longitude. Missing for aggregate records. |
| 8 | geo_id | MARKET | geo_id | Original geographical identifier from the dataset. Retained as a unique source identifier. |

### 3.2 Date and Dataset Information

| No. | Raw CSV field | Target table | Target column | Description / treatment |
|---:|---|---|---|---|
| 9 | price_date | MARKET_PRICE_RECORD | price_date | Date associated with the price record. |
| 10 | year | Derived | Not stored separately | Year derived from `price_date` to avoid storing redundant information. |
| 11 | month | Derived | Not stored separately | Month derived from `price_date` to avoid storing redundant information. |
| 12 | currency | MARKET_PRICE_RECORD | currency | Currency used for the price measurements. |
| 13 | components | PRODUCT | product_name, unit, index_weight | Contains product components, their units, and index weights. These values are represented as attributes of PRODUCT. |
| 14 | start_dense_data | MARKET_PRICE_RECORD | start_dense_data | Start of the dense data period. |
| 15 | last_survey_point | MARKET_PRICE_RECORD | last_survey_point | Last survey point recorded in the dataset. |
| 16 | data_coverage | MARKET_PRICE_RECORD | data_coverage | Data coverage information. |
| 17 | data_coverage_recent | MARKET_PRICE_RECORD | data_coverage_recent | Recent data coverage information. |
| 18 | index_confidence_score | MARKET_PRICE_RECORD | index_confidence_score | Confidence score associated with the index. |
| 19 | spatially_interpolated | MARKET_PRICE_RECORD | spatially_interpolated | Indicates whether the data is spatially interpolated. |

### 3.3 Individual Product Price Fields

The dataset contains 13 individual product fields. These are separate from the six measurement fields provided for each product in the next section.

Each field maps to `PRODUCT_PRICE.observed_price`, with the corresponding product identified by `product_id`.

| No. | Raw CSV field | Target table | Target column |
|---:|---|---|---|
| 20 | bananas | PRODUCT_PRICE | observed_price |
| 21 | beans | PRODUCT_PRICE | observed_price |
| 22 | cabbage | PRODUCT_PRICE | observed_price |
| 23 | cassava | PRODUCT_PRICE | observed_price |
| 24 | cassava_flour | PRODUCT_PRICE | observed_price |
| 25 | cassava_leaves | PRODUCT_PRICE | observed_price |
| 26 | maize | PRODUCT_PRICE | observed_price |
| 27 | maize_fao | PRODUCT_PRICE | observed_price |
| 28 | maize_flour | PRODUCT_PRICE | observed_price |
| 29 | meat_beef | PRODUCT_PRICE | observed_price |
| 30 | potatoes | PRODUCT_PRICE | observed_price |
| 31 | rice | PRODUCT_PRICE | observed_price |
| 32 | sorghum | PRODUCT_PRICE | observed_price |

These fields will be converted from the original wide format into product-specific records. The product name will identify the corresponding record in the PRODUCT table.

### 3.4 Product Measurement Fields

Each of the 13 products has six associated measurement fields:

- `o_` – opening measurement (provisional interpretation).
- `h_` – high measurement (provisional interpretation).
- `l_` – low measurement (provisional interpretation).
- `c_` – closing measurement (provisional interpretation).
- `inflation_` – inflation measurement.
- `trust_` – trust measurement.

The six fields map to the corresponding columns in `PRODUCT_PRICE`.

| No. | Raw CSV field | Target table | Target column |
|---:|---|---|---|
| 33 | o_bananas | PRODUCT_PRICE | open_value |
| 34 | h_bananas | PRODUCT_PRICE | high_value |
| 35 | l_bananas | PRODUCT_PRICE | low_value |
| 36 | c_bananas | PRODUCT_PRICE | close_value |
| 37 | inflation_bananas | PRODUCT_PRICE | inflation |
| 38 | trust_bananas | PRODUCT_PRICE | trust |
| 39 | o_beans | PRODUCT_PRICE | open_value |
| 40 | h_beans | PRODUCT_PRICE | high_value |
| 41 | l_beans | PRODUCT_PRICE | low_value |
| 42 | c_beans | PRODUCT_PRICE | close_value |
| 43 | inflation_beans | PRODUCT_PRICE | inflation |
| 44 | trust_beans | PRODUCT_PRICE | trust |
| 45 | o_cabbage | PRODUCT_PRICE | open_value |
| 46 | h_cabbage | PRODUCT_PRICE | high_value |
| 47 | l_cabbage | PRODUCT_PRICE | low_value |
| 48 | c_cabbage | PRODUCT_PRICE | close_value |
| 49 | inflation_cabbage | PRODUCT_PRICE | inflation |
| 50 | trust_cabbage | PRODUCT_PRICE | trust |
| 51 | o_cassava | PRODUCT_PRICE | open_value |
| 52 | h_cassava | PRODUCT_PRICE | high_value |
| 53 | l_cassava | PRODUCT_PRICE | low_value |
| 54 | c_cassava | PRODUCT_PRICE | close_value |
| 55 | inflation_cassava | PRODUCT_PRICE | inflation |
| 56 | trust_cassava | PRODUCT_PRICE | trust |
| 57 | o_cassava_flour | PRODUCT_PRICE | open_value |
| 58 | h_cassava_flour | PRODUCT_PRICE | high_value |
| 59 | l_cassava_flour | PRODUCT_PRICE | low_value |
| 60 | c_cassava_flour | PRODUCT_PRICE | close_value |
| 61 | inflation_cassava_flour | PRODUCT_PRICE | inflation |
| 62 | trust_cassava_flour | PRODUCT_PRICE | trust |
| 63 | o_cassava_leaves | PRODUCT_PRICE | open_value |
| 64 | h_cassava_leaves | PRODUCT_PRICE | high_value |
| 65 | l_cassava_leaves | PRODUCT_PRICE | low_value |
| 66 | c_cassava_leaves | PRODUCT_PRICE | close_value |
| 67 | inflation_cassava_leaves | PRODUCT_PRICE | inflation |
| 68 | trust_cassava_leaves | PRODUCT_PRICE | trust |
| 69 | o_maize | PRODUCT_PRICE | open_value |
| 70 | h_maize | PRODUCT_PRICE | high_value |
| 71 | l_maize | PRODUCT_PRICE | low_value |
| 72 | c_maize | PRODUCT_PRICE | close_value |
| 73 | inflation_maize | PRODUCT_PRICE | inflation |
| 74 | trust_maize | PRODUCT_PRICE | trust |
| 75 | o_maize_fao | PRODUCT_PRICE | open_value |
| 76 | h_maize_fao | PRODUCT_PRICE | high_value |
| 77 | l_maize_fao | PRODUCT_PRICE | low_value |
| 78 | c_maize_fao | PRODUCT_PRICE | close_value |
| 79 | inflation_maize_fao | PRODUCT_PRICE | inflation |
| 80 | trust_maize_fao | PRODUCT_PRICE | trust |
| 81 | o_maize_flour | PRODUCT_PRICE | open_value |
| 82 | h_maize_flour | PRODUCT_PRICE | high_value |
| 83 | l_maize_flour | PRODUCT_PRICE | low_value |
| 84 | c_maize_flour | PRODUCT_PRICE | close_value |
| 85 | inflation_maize_flour | PRODUCT_PRICE | inflation |
| 86 | trust_maize_flour | PRODUCT_PRICE | trust |
| 87 | o_meat_beef | PRODUCT_PRICE | open_value |
| 88 | h_meat_beef | PRODUCT_PRICE | high_value |
| 89 | l_meat_beef | PRODUCT_PRICE | low_value |
| 90 | c_meat_beef | PRODUCT_PRICE | close_value |
| 91 | inflation_meat_beef | PRODUCT_PRICE | inflation |
| 92 | trust_meat_beef | PRODUCT_PRICE | trust |
| 93 | o_potatoes | PRODUCT_PRICE | open_value |
| 94 | h_potatoes | PRODUCT_PRICE | high_value |
| 95 | l_potatoes | PRODUCT_PRICE | low_value |
| 96 | c_potatoes | PRODUCT_PRICE | close_value |
| 97 | inflation_potatoes | PRODUCT_PRICE | inflation |
| 98 | trust_potatoes | PRODUCT_PRICE | trust |
| 99 | o_rice | PRODUCT_PRICE | open_value |
| 100 | h_rice | PRODUCT_PRICE | high_value |
| 101 | l_rice | PRODUCT_PRICE | low_value |
| 102 | c_rice | PRODUCT_PRICE | close_value |
| 103 | inflation_rice | PRODUCT_PRICE | inflation |
| 104 | trust_rice | PRODUCT_PRICE | trust |
| 105 | o_sorghum | PRODUCT_PRICE | open_value |
| 106 | h_sorghum | PRODUCT_PRICE | high_value |
| 107 | l_sorghum | PRODUCT_PRICE | low_value |
| 108 | c_sorghum | PRODUCT_PRICE | close_value |
| 109 | inflation_sorghum | PRODUCT_PRICE | inflation |
| 110 | trust_sorghum | PRODUCT_PRICE | trust |

**Important:** The expanded meanings of the `o_`, `h_`, `l_`, and `c_` prefixes are provisional and must be checked against the dataset's official documentation. The original column names will be preserved in the raw dataset.

Missing measurement values will remain NULL where no value is available. They will not automatically be replaced with zero.

### 3.5 Food Price Index Fields

The food price index has its own six measurement fields. They are not individual product prices and will therefore be stored separately in the FOOD_PRICE_INDEX table.

| No. | Raw CSV field | Target table | Target column |
|---:|---|---|---|
| 111 | o_food_price_index | FOOD_PRICE_INDEX | open_value |
| 112 | h_food_price_index | FOOD_PRICE_INDEX | high_value |
| 113 | l_food_price_index | FOOD_PRICE_INDEX | low_value |
| 114 | c_food_price_index | FOOD_PRICE_INDEX | close_value |
| 115 | inflation_food_price_index | FOOD_PRICE_INDEX | inflation |
| 116 | trust_food_price_index | FOOD_PRICE_INDEX | trust |

## 4. Logical Data Dictionary

This section describes the proposed attributes of each database entity. Data types and field sizes will be specified during the Oracle implementation phase.

### 4.1 PROVINCE

| Attribute | Key | Description |
|---|---|---|
| province_id | PK | Unique province identifier. |
| province_name | Unique | Name of the province. |

### 4.2 DISTRICT

| Attribute | Key | Description |
|---|---|---|
| district_id | PK | Unique district identifier. |
| district_name | | Name of the district. |
| province_id | FK | References PROVINCE. |

The combination of `province_id` and `district_name` must be unique because a district name should not be repeated within the same province.

### 4.3 MARKET

| Attribute | Key | Description |
|---|---|---|
| market_id | PK | Unique market identifier. |
| geo_id | Unique | Original geographical identifier from the dataset. |
| market_name | | Name of the physical market or aggregate location. |
| latitude | | Geographic latitude, when available. |
| longitude | | Geographic longitude, when available. |
| district_id | FK | References DISTRICT; may be NULL when district information is unavailable or the location is an aggregate. |
| location_type | | Identifies whether the location is a physical market or an aggregate location. |

The `location_type` attribute will distinguish between:

- `PHYSICAL_MARKET` – a real physical market.
- `AGGREGATE` – an aggregate location such as `Market Average`.

The `geo_id` attribute is retained as a unique source identifier. It is not the primary key of MARKET.

### 4.4 PRODUCT

| Attribute | Key | Description |
|---|---|---|
| product_id | PK | Unique product identifier. |
| product_name | Unique | Name of the agricultural product. |
| unit | | Unit associated with the product, obtained from the components field. |
| index_weight | | Weight assigned to the product in the food price index. |

The product names, units, and index weights are extracted from the original `components` field. They are stored as attributes of PRODUCT because the dataset provides one component entry per product.

### 4.5 MARKET_PRICE_RECORD

| Attribute | Key | Description |
|---|---|---|
| record_id | PK | Unique price record identifier. |
| market_id | FK | References MARKET. |
| price_date | | Date associated with the price record. |
| currency | | Currency used in the price data. |
| start_dense_data | | Start of the dense data period. |
| last_survey_point | | Last survey point. |
| data_coverage | | Data coverage information. |
| data_coverage_recent | | Recent data coverage information. |
| index_confidence_score | | Index confidence score. |
| spatially_interpolated | | Indicates spatial interpolation. |

A market should have no more than one market price record for the same date in this dataset. The combination of `market_id` and `price_date` should therefore be unique.

### 4.6 PRODUCT_PRICE

| Attribute | Key | Description |
|---|---|---|
| product_price_id | PK | Unique product price identifier. |
| record_id | FK | References MARKET_PRICE_RECORD. |
| product_id | FK | References PRODUCT. |
| observed_price | | Value from the original product-specific field. |
| open_value | | Value from the corresponding `o_` field. |
| high_value | | Value from the corresponding `h_` field. |
| low_value | | Value from the corresponding `l_` field. |
| close_value | | Value from the corresponding `c_` field. |
| inflation | | Product inflation measurement. |
| trust | | Product trust measurement. |

Each product price record represents one product for one market price record.

The combination of `record_id` and `product_id` should be unique.

### 4.7 FOOD_PRICE_INDEX

| Attribute | Key | Description |
|---|---|---|
| food_index_id | PK | Unique food price index identifier. |
| record_id | FK, Unique | References MARKET_PRICE_RECORD. |
| open_value | | Opening index measurement (provisional interpretation). |
| high_value | | High index measurement (provisional interpretation). |
| low_value | | Low index measurement (provisional interpretation). |
| close_value | | Closing index measurement (provisional interpretation). |
| inflation | | Food price index inflation measurement. |
| trust | | Food price index trust measurement. |

Each market price record has at most one associated food price index record.

## 5. Primary Keys and Foreign Keys

The proposed primary keys are:

- PROVINCE: `province_id`
- DISTRICT: `district_id`
- MARKET: `market_id`
- PRODUCT: `product_id`
- MARKET_PRICE_RECORD: `record_id`
- PRODUCT_PRICE: `product_price_id`
- FOOD_PRICE_INDEX: `food_index_id`

The proposed foreign keys are:

| Table | Foreign key | References |
|---|---|---|
| DISTRICT | province_id | PROVINCE(province_id) |
| MARKET | district_id | DISTRICT(district_id) |
| MARKET_PRICE_RECORD | market_id | MARKET(market_id) |
| PRODUCT_PRICE | record_id | MARKET_PRICE_RECORD(record_id) |
| PRODUCT_PRICE | product_id | PRODUCT(product_id) |
| FOOD_PRICE_INDEX | record_id | MARKET_PRICE_RECORD(record_id) |

Additional proposed uniqueness rules:

- `PROVINCE.province_name` must be unique.
- The combination of `DISTRICT.province_id` and `DISTRICT.district_name` must be unique.
- `MARKET.geo_id` must be unique because it identifies the original market or aggregate location in the source dataset.
- `PRODUCT.product_name` must be unique.
- The combination of `MARKET_PRICE_RECORD.market_id` and `MARKET_PRICE_RECORD.price_date` must be unique.
- The combination of `PRODUCT_PRICE.record_id` and `PRODUCT_PRICE.product_id` must be unique.
- `FOOD_PRICE_INDEX.record_id` must be unique to allow at most one index record per market price record.

## 6. Relationships and Cardinality

The proposed relationships are:

1. One PROVINCE can have zero or many DISTRICTS. Each DISTRICT belongs to exactly one PROVINCE.
2. One DISTRICT can have zero or many MARKETS. A MARKET can belong to zero or one DISTRICT.
3. One MARKET can have many MARKET_PRICE_RECORD records. Each record belongs to exactly one MARKET.
4. One MARKET_PRICE_RECORD can have many PRODUCT_PRICE records. Each PRODUCT_PRICE record belongs to exactly one MARKET_PRICE_RECORD.
5. One PRODUCT can have many PRODUCT_PRICE records. Each PRODUCT_PRICE record refers to exactly one PRODUCT.
6. One MARKET_PRICE_RECORD can have zero or one FOOD_PRICE_INDEX record. Each FOOD_PRICE_INDEX record belongs to exactly one MARKET_PRICE_RECORD.

The relationships involving MARKET and DISTRICT allow optional district assignment because some source locations do not have an available district. Aggregate locations such as `Market Average` must not be represented as physical markets or actual districts.

## 7. Data Transformation and Cleaning Checklist

The following transformations will be considered during the data-cleaning phase. The original raw CSV will not be modified.

| Raw field or group | Required treatment |
|---|---|
| ISO3, country | Retain as Rwanda project-level context; no separate COUNTRY table is proposed. |
| price_date | Convert to a database DATE value. |
| start_dense_data | Check and convert to DATE if confirmed to contain dates. |
| last_survey_point | Check and convert to DATE if confirmed to contain dates. |
| lat, lon | Store as numeric geographical coordinates; preserve missing values where applicable. |
| Product price fields | Convert to numeric values where required. |
| o_, h_, l_, c_ fields | Convert to numeric values and verify their meanings using the official data dictionary. |
| inflation_ fields | Convert to numeric values; preserve missing values. |
| trust_ fields | Convert to numeric values. |
| data_coverage fields | Verify their original meaning and appropriate representation before implementation. |
| spatially_interpolated | Verify and represent as a suitable logical value. |
| components | Extract product names, units, and index weights into PRODUCT attributes. |
| year, month | Derive from price_date rather than storing redundant values. |
| maize_fao unit | Check the original capitalization difference (`1 Kg` compared with `1 KG`) during standardization. |
| adm1_name, adm2_name | Standardize administrative references while preserving aggregate and unavailable values correctly. |
| geo_id | Preserve as a unique source identifier in MARKET. |

## 8. Mapping Summary

The original dataset contains 116 columns. Their proposed treatment is summarized below:

| Field group | Number of columns | Treatment |
|---|---:|---|
| Country, administrative and market information | 8 | Mapped to PROVINCE, DISTRICT and MARKET, except ISO3 and country, which remain project-level context. |
| Date and dataset information | 11 | Mapped to MARKET_PRICE_RECORD, PRODUCT attributes or derived from price_date. |
| Individual product fields | 13 | Mapped to PRODUCT_PRICE.observed_price. |
| Product measurement fields | 78 | Mapped to PRODUCT_PRICE measurement attributes. |
| Food price index fields | 6 | Mapped to FOOD_PRICE_INDEX. |
| **Total** | **116** | **All raw columns accounted for.** |

No raw field has been silently discarded. Fields that are derived or retained as project-level context rather than stored separately are explicitly identified above.

## 9. Conclusion

The proposed logical design transforms the original wide dataset into seven related entities that reduce repeated product and location information.

The design separates administrative information, market information, product information, market price records, individual product measurements, and food price index measurements.

The use of primary keys and foreign keys establishes relationships between these entities while allowing the system to store and compare agricultural prices across markets and dates.

The logical Entity Relationship Diagram (ERD) visually represents these entities, their primary keys, foreign keys, relationships, cardinality, and optionality.