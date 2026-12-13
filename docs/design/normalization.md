
# Data Normalization – AgriPrice Rwanda

## 1. Unnormalized Form (UNF)

### 1.1 Description

The original AgriPrice Rwanda dataset is provided as a wide CSV file containing 26,768 records and 116 columns.

Each record represents monthly food price information for a particular market or aggregate location.

The original dataset contains geographical information, market details, dates, currency, product prices, inflation values, trust values, and food price index information.

Although most individual columns contain single values, the dataset has a wide structure with repeated groups of product-related columns. It also contains a `components` field that stores multiple product descriptions, units, and index weights within one field.

Each of the 13 food products has its own group of price-related columns.

### 1.2 Original Data Structure

The following table shows five actual records from the original CSV file. It illustrates how market information and repeated product-related columns are stored together.

| geo_id | adm1_name | adm2_name | mkt_name | price_date | currency | o_bananas | h_bananas | l_bananas | c_bananas | o_beans | h_beans | l_beans | c_beans |
|---|---|---|---|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| gid_-16500000298700000 | Northern Province | Gakenke | Base | 2007-01-01 | RWF | 215.20 | 228.59 | 204.64 | 216.80 | 243.44 | 257.01 | 231.62 | 243.56 |
| gid_-16500000298700000 | Northern Province | Gakenke | Base | 2007-02-01 | RWF | 218.23 | 230.30 | 206.16 | 213.64 | 244.45 | 257.15 | 231.74 | 238.50 |
| gid_-16500000298700000 | Northern Province | Gakenke | Base | 2007-03-01 | RWF | 214.29 | 225.40 | 203.18 | 214.07 | 236.57 | 249.32 | 224.56 | 249.32 |
| gid_-16500000298700000 | Northern Province | Gakenke | Base | 2007-04-01 | RWF | 215.29 | 225.84 | 204.74 | 212.47 | 253.71 | 267.37 | 240.06 | 259.56 |
| gid_-16500000298700000 | Northern Province | Gakenke | Base | 2007-05-01 | RWF | 214.04 | 224.23 | 203.85 | 216.90 | 263.36 | 276.57 | 250.15 | 263.98 |

*Source: Original AgriPrice Rwanda CSV dataset, first five records, selected columns.*

### 1.3 Repeating Groups

The original CSV contains repeated groups of columns for the 13 food products.

For example, bananas have the following columns:

- `o_bananas`
- `h_bananas`
- `l_bananas`
- `c_bananas`
- `inflation_bananas`
- `trust_bananas`

Beans have a similar group:

- `o_beans`
- `h_beans`
- `l_beans`
- `c_beans`
- `inflation_beans`
- `trust_beans`

The same pattern is repeated for the other food products.

These repeated groups make the original structure wide and make it more difficult to manage product information independently.

### 1.4 Multi-Valued Field

The `components` column contains multiple product descriptions, units, and index weights within a single CSV field.

For example, it contains entries such as:

- bananas (1 KG, Index Weight = 1)
- beans (1 KG, Index Weight = 1)
- cabbage (1 KG, Index Weight = 1)
- maize (1 KG, Index Weight = 0.5)
- maize_fao (1 Kg, Index Weight = 0.5)

The `components` value is identical across all 26,768 records in the inspected dataset.

Although the information is repeated in the raw file, it describes product metadata rather than a separate monthly market observation. It can therefore be represented as individual product rows in the Product table.

### 1.5 Problems Identified in the Original Structure

The following structural issues were identified:

1. Repeated groups of columns exist for different food products.
2. Product information and product price measures are stored in the same wide record.
3. The `components` field contains multiple product descriptions, units, and index weights in one field.
4. Geographical information is repeated across records for the same market.
5. Market information and monthly price information are stored together.
6. Food Price Index information is stored alongside individual product price information.

### 1.6 Proposed Transformation

The original structure will be reorganized into smaller related tables.

Product information will be separated from product price measures. Geographical information will be separated into Province, District, and Market tables. Monthly market observations will be separated from individual product prices.

The next normalization stage will examine how to achieve First Normal Form (1NF) by addressing the repeated product groups and the multi-valued `components` field.

**Dependencies removed at this stage:** None. This section describes the original dataset before normalization.

---

## 2. First Normal Form (1NF)

### 2.1 Description

First Normal Form (1NF) requires each field to contain a single atomic value and each record to be uniquely identifiable.

The original CSV contains a `components` column that stores multiple product descriptions, units, and index weights in one field.

It also contains repeated groups of product-related columns for the 13 food products.

To move towards 1NF, product price information is reorganized so that each product has its own row instead of being represented by a separate group of columns.

### 2.2 Handling the Repeated Product Groups

In the original CSV, product price information is stored in repeated groups of columns.

For example, bananas and beans have separate columns for opening, high, low, close, inflation, and trust values.

These groups can be reorganized into individual product price records.

The following table shows five actual product records from the January 2007 observation for Base market in Gakenke District.

| geo_id | price_date | product | open_value | high_value | low_value | close_value | trust |
|---|---|---|---:|---:|---:|---:|---:|
| gid_-16500000298700000 | 2007-01-01 | bananas | 215.20 | 228.59 | 204.64 | 216.80 | 6.3 |
| gid_-16500000298700000 | 2007-01-01 | beans | 243.44 | 257.01 | 231.62 | 243.56 | 7.3 |
| gid_-16500000298700000 | 2007-01-01 | cabbage | 69.24 | 75.12 | 64.85 | 70.00 | 7.7 |
| gid_-16500000298700000 | 2007-01-01 | cassava | 144.38 | 151.62 | 138.78 | 145.20 | 7.2 |
| gid_-16500000298700000 | 2007-01-01 | cassava_flour | 183.21 | 191.53 | 177.54 | 184.56 | 7.1 |

*Source: Original AgriPrice Rwanda CSV dataset, January 2007 record, selected product columns.*

The inflation values for these five products are missing in the original dataset. They have not been replaced with zero.

In this reorganized structure, each row represents one product's price information for a particular market and date.

### 2.3 Handling the Multi-Valued Components Field

The original `components` field stores multiple product descriptions and index weights in one cell.

To represent this information using atomic values, the entries are separated into individual product rows.

The following table shows five entries taken from the original `components` field.

| product_name | unit | index_weight |
|---|---|---:|
| bananas | 1 KG | 1 |
| beans | 1 KG | 1 |
| cabbage | 1 KG | 1 |
| maize | 1 KG | 0.5 |
| maize_fao | 1 Kg | 0.5 |

*Source: Original AgriPrice Rwanda CSV dataset, `components` field.*

Each product name, unit, and index weight is now represented as a separate value.

Because the `components` field is identical across the inspected dataset, these product details can be maintained in the Product table rather than creating another independent entity.

### 2.4 Changes Made to Achieve 1NF

The following changes are proposed:

1. Reorganize the repeated product price columns into individual product price records.
2. Separate the multiple product entries stored in the `components` field.
3. Store product names, units, and index weights in separate columns.
4. Ensure that each row represents one product's price information for a particular market and date.
5. Keep missing price and inflation values as NULL rather than replacing them with zero.

### 2.5 Result of 1NF

After the proposed 1NF transformation:

- Each field contains a single value.
- Each product price record represents one product.
- Product information is no longer stored in repeated groups of columns.
- The entries in the `components` field are represented as separate product records.
- Each product price record can be identified using the market identifier, price date, and product identifier.

For the normalization analysis, the natural composite identifier is:

`(geo_id, price_date, product_id)`

This natural identifier is used to explain dependencies during normalization. The final logical design will use surrogate primary keys.

**Dependencies removed at this stage:** Repeating groups and the multi-valued `components` field are addressed by reorganizing product information into individual rows and separating the entries into atomic product attributes. Partial and transitive dependencies are examined in the following stages.

---

## 3. Second Normal Form (2NF)

### 3.1 Description

Second Normal Form (2NF) requires a table to satisfy First Normal Form (1NF), and every non-key attribute must depend on the whole candidate key rather than only part of it.

In the proposed 1NF product price structure, a product price record is identified by a combination of:

- `geo_id` – identifies the market.
- `price_date` – identifies the monthly market observation.
- `product_id` – identifies the food product.

The natural composite key is:

`(geo_id, price_date, product_id)`

However, some attributes depend only on part of this composite key.

For example:

- Market name and market location depend on `geo_id`.
- Product name, unit, and index weight depend on `product_id`.
- Currency and market observation metadata depend on the market and date.
- Product price measurements depend on the complete combination of market, date, and product.

These partial dependencies must be removed to achieve 2NF.

### 3.2 Identification of Partial Dependencies

The following dependencies can be identified:

| Attributes | Dependency | Explanation |
|---|---|---|
| `geo_id` → `mkt_name`, `lat`, `lon` | Partial dependency | Market details depend on the market identifier. |
| `geo_id` → `adm1_name`, `adm2_name` | Partial dependency | Administrative location information depends on the market identifier. |
| `product_id` → `product_name`, `unit`, `index_weight` | Partial dependency | Product details depend on the product identifier. |
| `(geo_id, price_date)` → `currency` and observation metadata | Partial dependency | Monthly observation details depend on the market and date, not on the product. |
| `(geo_id, price_date, product_id)` → product price measurements | Full dependency | Individual product price measurements depend on the complete natural composite key. |

The partial dependencies occur because some attributes depend on only part of the composite key rather than the entire key.

### 3.3 Decomposition to Remove Partial Dependencies

To remove partial dependencies, the 1NF structure is divided into related tables.

#### A. Market

Stores information about each market.

| geo_id | mkt_name | adm1_name | adm2_name |
|---|---|---|---|
| gid_-16500000298700000 | Base | Northern Province | Gakenke |

The market identifier determines the market name and its geographical information.

#### B. Product

Stores information about the food products.

| product_id | product_name | unit | index_weight |
|---|---|---|---:|
| P01 | bananas | 1 KG | 1 |
| P02 | beans | 1 KG | 1 |
| P03 | cabbage | 1 KG | 1 |
| P04 | cassava | 1 KG | 1 |
| P05 | cassava_flour | 1 KG | 1 |

The product identifiers shown above are illustrative identifiers proposed for the logical design. They are not original CSV values.

The product identifier determines the product name, unit, and index weight.

#### C. Market Price Record

Stores the monthly observation associated with a market.

| geo_id | price_date | currency |
|---|---|---|
| gid_-16500000298700000 | 2007-01-01 | RWF |
| gid_-16500000298700000 | 2007-02-01 | RWF |
| gid_-16500000298700000 | 2007-03-01 | RWF |
| gid_-16500000298700000 | 2007-04-01 | RWF |
| gid_-16500000298700000 | 2007-05-01 | RWF |

The combination of `geo_id` and `price_date` identifies a market's monthly price record.

#### D. Product Price

Stores the price information for each product within a market price record.

| geo_id | price_date | product_id | open_value | high_value | low_value | close_value | trust |
|---|---|---|---:|---:|---:|---:|---:|
| gid_-16500000298700000 | 2007-01-01 | P01 | 215.20 | 228.59 | 204.64 | 216.80 | 6.3 |
| gid_-16500000298700000 | 2007-01-01 | P02 | 243.44 | 257.01 | 231.62 | 243.56 | 7.3 |
| gid_-16500000298700000 | 2007-01-01 | P03 | 69.24 | 75.12 | 64.85 | 70.00 | 7.7 |
| gid_-16500000298700000 | 2007-01-01 | P04 | 144.38 | 151.62 | 138.78 | 145.20 | 7.2 |
| gid_-16500000298700000 | 2007-01-01 | P05 | 183.21 | 191.53 | 177.54 | 184.56 | 7.1 |

*Source: Original AgriPrice Rwanda CSV dataset, January 2007 record for Base market, selected product values. Product identifiers are illustrative. Missing inflation values are not displayed and have not been replaced with zero.*

The natural key of the Product Price relation is the combination of `geo_id`, `price_date`, and `product_id`.

#### E. Food Price Index

Food Price Index measurements describe the overall food price index for a market observation rather than the price of an individual product.

They are therefore maintained separately from individual product prices.

| geo_id | price_date | open_value | high_value | low_value | close_value |
|---|---|---|---|---|---|
| gid_-16500000298700000 | 2007-01-01 | Original dataset value | Original dataset value | Original dataset value | Original dataset value |

*Note: The table illustrates the structure of the Food Price Index relation. The values are not reproduced here because they have not been independently verified for this example.*

The natural key is `(geo_id, price_date)`, because the index belongs to a particular market observation.

### 3.4 Changes Made to Achieve 2NF

The following changes are proposed:

1. Separate market information into a Market table.
2. Separate product information into a Product table.
3. Store monthly market observations in a Market Price Record table.
4. Store individual product price estimates in a Product Price table.
5. Store overall food price index measurements separately in a Food Price Index table.
6. Link the tables using primary keys and foreign keys.
7. Keep product attributes such as unit and index weight in the Product table rather than repeating them in individual price records.

### 3.5 Result of 2NF

After the proposed decomposition:

- Market information is stored separately from product price information.
- Product information is stored independently of individual price records.
- Monthly market observations are stored separately from individual product prices.
- Food Price Index measurements are maintained separately from individual product prices.
- Product price measurements depend on the complete natural composite key.
- Partial dependencies are removed from the product price relation.

**Dependencies removed at this stage:** Partial dependencies are removed by separating attributes that depend only on `geo_id`, `product_id`, or `(geo_id, price_date)` from attributes that depend on the complete product price key.

Transitive dependencies will be examined in the next stage, Third Normal Form (3NF).

---

## 4. Third Normal Form (3NF)

### 4.1 Description

Third Normal Form (3NF) requires a table to satisfy Second Normal Form (2NF) and have no transitive dependencies of non-key attributes on a candidate key.

A transitive dependency occurs when a non-key attribute depends on another non-key attribute rather than depending directly on the key.

In the AgriPrice Rwanda dataset, geographical information provides an example of a transitive dependency.

A market belongs to a district, and a district belongs to a province. Therefore, province information can be obtained through the district instead of being repeated in every market record.

### 4.2 Identification of Transitive Dependencies

The following geographical dependencies are identified:

- `geo_id` determines the market information.
- `adm2_name` identifies the district when a valid district is available.
- `adm2_name` determines the province through the administrative hierarchy for valid district records.

The geographical relationship can be represented as:

`geo_id → adm2_name → adm1_name`

For example:

| geo_id | mkt_name | adm2_name | adm1_name |
|---|---|---|---|
| gid_-16500000298700000 | Base | Gakenke | Northern Province |

The market identifier determines the district, while the district determines the province.

Storing both district and province information directly in the Market table would cause province names to be repeated for markets belonging to the same district.

This dependency applies to valid geographical records. Special values such as `Market Average` and `Administrative unit not available` must not be treated as ordinary physical market or district names.

### 4.3 Decomposition to Remove Transitive Dependencies

To remove the geographical transitive dependency, the geographical information is separated into three related tables.

#### A. Province

Stores the province information.

| province_id | province_name |
|---|---|
| PR01 | Northern Province |
| PR02 | Eastern Province |
| PR03 | Western Province |
| PR04 | Southern Province |
| PR05 | Kigali City |

*Note: The identifiers PR01–PR05 are illustrative identifiers proposed for the logical design. They are not original CSV values.*

#### B. District

Stores district information and links each district to its province.

| district_id | district_name | province_id |
|---|---|---|
| D01 | Gakenke | PR01 |

*Note: D01 is an illustrative identifier. Gakenke and Northern Province are actual values from the original dataset.*

#### C. Market

Stores market information and links each market to its district when district information is available.

| market_id | geo_id | market_name | district_id | latitude | longitude | location_type |
|---|---|---|---|---|---|---|
| M01 | gid_-16500000298700000 | Base | D01 | Original latitude | Original longitude | PHYSICAL_MARKET |

*Note: M01 and D01 are illustrative identifiers. The latitude and longitude are represented as original dataset values and are not invented values.*

The Market table references the District table through `district_id`. The District table references the Province table through `province_id`.

The `Market Average` aggregate entry requires special handling because it does not represent a physical market and has no geographical coordinates. It is classified as an aggregate location using `location_type`, rather than being assigned an invented district or province.

The dataset also contains the value `Administrative unit not available` for some geographical records. This value must be reviewed during data cleaning rather than treated as a confirmed district name.

The `district_id` in the Market table is therefore optional. Latitude and longitude are also optional because some aggregate entries do not have geographical coordinates.

### 4.4 Other Entity Separation

Product information is maintained independently from product price records.

The Product table stores:

- Product name
- Unit
- Index weight

The Product Price table stores the measurements associated with a particular product and market observation.

The index weights found in the original `components` field are associated with the relevant product information rather than repeated inside every monthly product price record.

The Market Price Record table stores the monthly observation information, including:

- Price date
- Currency
- Start dense data
- Last survey point
- Data coverage
- Recent data coverage
- Index confidence score
- Spatial interpolation indicator

The Food Price Index information is maintained separately from individual product prices because it represents an overall index rather than the price of one particular food product.

### 4.5 Changes Made to Achieve 3NF

The following changes are proposed:

1. Separate province information into a Province table.
2. Separate district information into a District table.
3. Link each district to its province using a foreign key.
4. Link each market to its district using an optional foreign key.
5. Keep product information separate from product price records.
6. Associate product units and index weights with the relevant product information.
7. Keep overall food price index information separate from individual product prices.
8. Store monthly observation metadata in the Market Price Record table.
9. Distinguish aggregate market entries from physical market locations.

### 4.6 Result of 3NF

After the proposed decomposition:

- Province information is stored once in the Province table.
- District information is stored once in the District table.
- Market information is stored in the Market table.
- Product information is stored independently of monthly price records.
- Product price measurements are linked to the corresponding market observation and product.
- Overall food price index information is separated from individual product prices.
- Monthly observation metadata is stored with its market price record.
- Transitive dependencies in the geographical information are removed.

**Dependencies removed at this stage:** The transitive dependency between market, district, and province information is removed by separating geographical information into Province, District, and Market tables.

### 4.7 Proposed Final Normalized Entities

The following seven entities form the final logical database design.

#### 1. PROVINCE

| Attribute | Description |
|---|---|
| province_id | Primary key |
| province_name | Name of the province |

#### 2. DISTRICT

| Attribute | Description |
|---|---|
| district_id | Primary key |
| district_name | Name of the district |
| province_id | Foreign key referencing PROVINCE |

#### 3. MARKET

| Attribute | Description |
|---|---|
| market_id | Primary key |
| geo_id | Unique source market identifier |
| market_name | Name of the market or aggregate location |
| district_id | Optional foreign key referencing DISTRICT |
| latitude | Optional geographical latitude |
| longitude | Optional geographical longitude |
| location_type | Classification of physical market or aggregate location |

#### 4. PRODUCT

| Attribute | Description |
|---|---|
| product_id | Primary key |
| product_name | Unique product name |
| unit | Product measurement unit |
| index_weight | Product index weight |

#### 5. MARKET_PRICE_RECORD

| Attribute | Description |
|---|---|
| record_id | Primary key |
| market_id | Foreign key referencing MARKET |
| price_date | Date of the market observation |
| currency | Currency used for the price information |
| start_dense_data | Source observation metadata |
| last_survey_point | Source observation metadata |
| data_coverage | Source observation metadata |
| data_coverage_recent | Source observation metadata |
| index_confidence_score | Source observation metadata |
| spatially_interpolated | Source observation metadata |

#### 6. PRODUCT_PRICE

| Attribute | Description |
|---|---|
| product_price_id | Primary key |
| record_id | Foreign key referencing MARKET_PRICE_RECORD |
| product_id | Foreign key referencing PRODUCT |
| observed_price | Observed product price, where applicable |
| open_value | Opening price estimate |
| high_value | High price estimate |
| low_value | Low price estimate |
| close_value | Closing price estimate |
| inflation | Product inflation value |
| trust | Product trust value |

#### 7. FOOD_PRICE_INDEX

| Attribute | Description |
|---|---|
| food_index_id | Primary key |
| record_id | Unique foreign key referencing MARKET_PRICE_RECORD |
| open_value | Opening food price index value |
| high_value | High food price index value |
| low_value | Low food price index value |
| close_value | Closing food price index value |
| inflation | Food price index inflation value |
| trust | Food price index trust value |

### 4.8 Final Key and Uniqueness Rules

The final logical design uses individual surrogate primary keys for the entities.

The following uniqueness rules preserve the natural identifiers and prevent duplicate records:

| Entity | Unique rule |
|---|---|
| PROVINCE | `province_name` |
| DISTRICT | `(province_id, district_name)` |
| MARKET | `geo_id` |
| PRODUCT | `product_name` |
| MARKET_PRICE_RECORD | `(market_id, price_date)` |
| PRODUCT_PRICE | `(record_id, product_id)` |
| FOOD_PRICE_INDEX | `record_id` |

The natural composite identifiers used in the normalization explanation are therefore preserved as unique constraints where appropriate, while the final tables use their own surrogate primary keys.

### 4.9 Final Relationships

The seven entities have the following relationships:

1. One PROVINCE can have zero or many DISTRICTS. Each DISTRICT belongs to exactly one PROVINCE.
2. One DISTRICT can have zero or many MARKETS. A MARKET can belong to zero or one DISTRICT.
3. One MARKET can have zero or many MARKET_PRICE_RECORDS. Each MARKET_PRICE_RECORD belongs to exactly one MARKET.
4. One MARKET_PRICE_RECORD can have zero or many PRODUCT_PRICE records. Each PRODUCT_PRICE belongs to exactly one MARKET_PRICE_RECORD.
5. One PRODUCT can appear in zero or many PRODUCT_PRICE records. Each PRODUCT_PRICE refers to exactly one PRODUCT.
6. One MARKET_PRICE_RECORD can have zero or one FOOD_PRICE_INDEX. Each FOOD_PRICE_INDEX belongs to exactly one MARKET_PRICE_RECORD.

These relationships are represented in the final logical ERD using crow's-foot notation.

---

## 5. Conclusion

The normalization process reorganizes the original wide CSV structure into seven related entities.

The UNF stage identifies repeated product groups, the multi-valued `components` field, and repeated market and geographical information.

The 1NF stage reorganizes the product price information into individual product records and separates product metadata into atomic values.

The 2NF stage removes partial dependencies by separating market information, product information, monthly market observations, product prices, and food price index information.

The 3NF stage removes geographical transitive dependencies by separating Province, District, and Market information.

The final logical design consists of seven entities:

1. PROVINCE
2. DISTRICT
3. MARKET
4. PRODUCT
5. MARKET_PRICE_RECORD
6. PRODUCT_PRICE
7. FOOD_PRICE_INDEX

The resulting design provides a structured foundation for the AgriPrice Rwanda database implementation.
