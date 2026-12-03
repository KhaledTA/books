# Datasets and data dictionaries

From Appendix D of *AI-Assisted Data Analytics*. Each dataset keeps its own licence (see each section).

## D.1 Overview

| Dataset | Rows | Kind | Source and terms | Chapters |
|---|---|---|---|---|
| Telco Customer Churn | 7,043 customers | Real-looking sample data | IBM, Apache 2.0 | 1, 2, 5, 7, 8, 11 |
| Chinook music store | 59 customers, 412 invoices, 3,503 tracks | Sample database | Luis Rocha, MIT licence (v1.4.5) | 3, 4, 8, 9 |
| California Housing | 20,640 districts | Real (1990 US census) | Pace & Barry (1997), via A. Géron, Apache 2.0 | 6, 8 |
| Advertising | 200 markets | Teaching dataset | *An Introduction to Statistical Learning* | 6 |
| NYC taxi trips (sample) | 6,433 trips | Real (NYC TLC, March 2019) | Seaborn example data | 5 (workshops) |
| Anscombe's quartet | 44 points | Classic teaching data | Anscombe (1973), via Seaborn | 2 |
| Chapter 1 files | 20 and 13 rows | Sample and synthetic | Book repository | 1 |
| HR files (employees, reviews) | 200 and 198 rows | Synthetic | Book repository | 8 |
| Support tickets | 300 tickets | Synthetic | Book repository | 9 |
| BrightMart | 20 million sales lines | Synthetic | Book repository (`brightmart_setup.sql`) | 10, 11 |
| NYC TLC trip records | Millions per month | Real open data | City of New York, TLC | Assignments 5 and 10 |

## D.2 Telco Customer Churn

**Source.** IBM sample data, repository `IBM/telco-customer-churn-on-icp4d`, Apache 2.0 licence.
**Load.**

```python
import pandas as pd
URL = ("https://raw.githubusercontent.com/IBM/telco-customer-churn-on-icp4d/"
       "master/data/Telco-Customer-Churn.csv")
df = pd.read_csv(URL)          # 7,043 rows, 21 columns
```

**Grain.** One row per customer of a fictional telecommunications company, observed at one point in time; `Churn` tells whether the customer left during the last month.

| Column | Type | Values and meaning |
|---|---|---|
| `customerID` | text | Unique identifier (e.g., `7590-VHVEG`) |
| `gender` | categorical | Female, Male |
| `SeniorCitizen` | binary (0/1) | 1 = senior customer (16.2%) — a category stored as a number |
| `Partner`, `Dependents` | Yes/No | Lives with a partner; has dependants |
| `tenure` | integer | Months as a customer (0 to 72) |
| `PhoneService` | Yes/No | Has phone service |
| `MultipleLines` | categorical | Yes, No, No phone service |
| `InternetService` | categorical | DSL, Fiber optic, No |
| `OnlineSecurity`, `OnlineBackup`, `DeviceProtection`, `TechSupport`, `StreamingTV`, `StreamingMovies` | categorical | Yes, No, No internet service — the six "add-on" services |
| `Contract` | ordinal | Month-to-month, One year, Two year |
| `PaperlessBilling` | Yes/No | Receives electronic bills |
| `PaymentMethod` | categorical | Electronic check, Mailed check, Bank transfer (automatic), Credit card (automatic) |
| `MonthlyCharges` | decimal (USD) | Current monthly bill (18.25 to 118.75) |
| `TotalCharges` | text → decimal (USD) | Total billed to date; **stored as text** because 11 values are blank |
| `Churn` | Yes/No | Target: 1,869 Yes (26.5%) |

**Known issues.** 11 blank `TotalCharges` values, all for customers with tenure 0 (not yet billed; Chapter 5, Section 5.6). "No internet service" and "No phone service" repeat the information of `InternetService` and `PhoneService`, which creates duplicated columns after one-hot encoding (Chapter 7). `TotalCharges` is roughly `tenure × MonthlyCharges`. The data is a snapshot: features and outcome are recorded together (Chapter 7, Section 7.2).

**Derived files.** `chapter01/ch01_telco_sample20.csv` (first 20 rows, 9 columns) and `chapter08/data/ch08_telco_split.csv` (all rows with a `Set` column Train/Test reproducing the split of Chapter 7).

## D.3 Chinook Music Store

**Source.** `lerocha/chinook-database` on GitHub, release v1.4.5, MIT licence. The book uses the SQLite file (Chapters 3 and 4) and the PostgreSQL script (Chapter 9 and Workshop 3.6).

```python
import urllib.request, sqlite3
URL = "https://github.com/lerocha/chinook-database/releases/download/v1.4.5/Chinook_Sqlite.sqlite"
urllib.request.urlretrieve(URL, "chinook.sqlite")
con = sqlite3.connect("chinook.sqlite")
```

**Grain.** A relational database of a fictional digital music store, 2009–2013.

| Table | Rows | One row per | Key columns |
|---|---|---|---|
| `Customer` | 59 | customer | `CustomerId`, `Country`, `SupportRepId` → `Employee` |
| `Employee` | 8 | employee | `EmployeeId`, `ReportsTo` (self-reference), `Title` |
| `Invoice` | 412 | invoice | `InvoiceId`, `CustomerId`, `InvoiceDate`, `BillingCountry`, `Total` |
| `InvoiceLine` | 2,240 | line of an invoice | `InvoiceId`, `TrackId`, `UnitPrice`, `Quantity` |
| `Track` | 3,503 | track | `TrackId`, `AlbumId`, `GenreId`, `MediaTypeId`, `UnitPrice` |
| `Album` | 347 | album | `AlbumId`, `ArtistId`, `Title` |
| `Artist` | 275 | artist | `ArtistId`, `Name` |
| `Genre` | 25 | genre | `GenreId`, `Name` |
| `MediaType` | 5 | media type | `MediaTypeId`, `Name` |
| `Playlist`, `PlaylistTrack` | 18, 8,715 | playlist; track in a playlist | many-to-many bridge |

**Known issues and conventions.** Dates are stored as text in SQLite (`'2013-01-01 00:00:00'`); compare with ranges. 13 customers have no invoice in 2013, so per-customer 2013 revenue needs a `LEFT JOIN`. In the PostgreSQL version, names are in lower case with underscores (`invoice`, `customer_id`, `invoice_date`).

**Derived files.** `chapter08/data/chinook_customers.csv` and `chinook_invoices.csv` (exports for the Alteryx workflows), `country_regions.xlsx` and `regional_targets.xlsx` (reference tables created for Chapter 8).

## D.4 California Housing

**Source.** 1990 US census, published by Pace and Barry (1997); version of A. Géron's *Hands-On Machine Learning* (repository `ageron/handson-ml2`, Apache 2.0).

```python
URL = ("https://raw.githubusercontent.com/ageron/handson-ml2/master/"
       "datasets/housing/housing.csv")
housing = pd.read_csv(URL)     # 20,640 rows, 10 columns
```

**Grain.** One row per **census block group** ("district") in California, not per house.

| Column | Meaning |
|---|---|
| `longitude`, `latitude` | Location of the district |
| `housing_median_age` | Median age of the houses (years), capped at 52 |
| `total_rooms`, `total_bedrooms` | Total rooms and bedrooms in the district (counts, not per house) |
| `population`, `households` | People and households in the district |
| `median_income` | Median household income, in **tens of thousands of USD**, capped |
| `median_house_value` | Target: median house value (USD), **capped at 500,001** (965 districts) |
| `ocean_proximity` | <1H OCEAN (9,136), INLAND (6,551), NEAR OCEAN (2,658), NEAR BAY (2,290), ISLAND (5) |

**Known issues.** 207 missing `total_bedrooms`; capped values for age, income and house value; counts rather than averages (divide by `households` for per-household figures); 1990 data, unsuitable for any current decision (Chapter 6).

**Derived file.** `chapter08/data/ch08_housing_split.csv` (with the `Set` column of the Chapter 6 split).

## D.5 Advertising

**Source.** Teaching dataset from James, Witten, Hastie, Tibshirani and Taylor, *An Introduction to Statistical Learning*; copy at `https://raw.githubusercontent.com/selva86/datasets/master/Advertising.csv`. Use for teaching only.

| Column | Meaning |
|---|---|
| (unnamed first column) | Row number — drop it when loading (`index_col=0`) |
| `TV`, `radio`, `newspaper` | Advertising budget in each medium (thousands of USD) |
| `sales` | Units sold (thousands) |

**Grain.** One row per market (200 markets). **Known issue.** Observational data: coefficients describe associations, and the newspaper coefficient changes sign depending on the other variables in the model (Chapter 6, Section 6.10).

## D.6 NYC Taxi Trips (Seaborn Sample) and NYC TLC Records

**Seaborn sample.** 6,433 taxi trips from March 2019, a sample of the NYC Taxi and Limousine Commission (TLC) records distributed with the Seaborn library:

```python
taxis = pd.read_csv("https://raw.githubusercontent.com/mwaskom/seaborn-data/master/taxis.csv",
                    parse_dates=["pickup", "dropoff"])
```

| Column | Meaning |
|---|---|
| `pickup`, `dropoff` | Start and end time of the trip |
| `passengers`, `distance` | Number of passengers; distance in miles |
| `fare`, `tip`, `tolls`, `total` | Amounts in USD |
| `color` | yellow or green taxi |
| `payment` | credit card or cash (44 missing) |
| `pickup_zone`, `dropoff_zone`, `pickup_borough`, `dropoff_borough` | TLC zones and boroughs (26 to 45 missing) |

**Known issues.** Tips paid in cash are not recorded (tips look like zero for cash payments); trips of zero distance or zero duration; long airport trips flagged as outliers but genuine (Chapter 5, Workshops 5.2 and 5.3).

**Full TLC records.** The City of New York publishes monthly trip records (Yellow, Green, For-Hire Vehicles) in Parquet format on the TLC "Trip Record Data" page, with a data dictionary for each type. One month of Yellow Taxi data contains several million trips: suitable for Assignment 10 (upload it to a Databricks volume) and for the mid-term project. Read the data dictionary first — payment codes, rate codes and location IDs are numbers that need a lookup table.

## D.7 Anscombe's Quartet

Four small datasets (11 points each) constructed by F. J. Anscombe in 1973, with identical means, variances and correlation but very different shapes (Chapter 2, Figure 2.1). Load with `sns.load_dataset("anscombe")`; columns `dataset` (I to IV), `x`, `y`.

## D.8 Chapter 1 Files

| File | Rows | Content |
|---|---|---|
| `ch01_telco_sample20.csv` | 20 | First 20 Telco customers, 9 columns, for the hand calculations of Section 1.11 (30% churn in the sample; month-to-month 6 of 12) |
| `ch01_messy_customers.csv` | 13 | Fictional customer list with deliberate errors (duplicates, inconsistent spellings, impossible values, missing data) for the data-quality exercises |

## D.9 HR Files (Chapter 8)

Synthetic files created for the Alteryx workflows of Chapter 8, with realistic data-quality problems.

| File | Rows | Columns | Deliberate issues |
|---|---|---|---|
| `employees.csv` | 200 | `EmpID`, `Name`, `Department`, `HireDate` | 18 spellings of 6 departments (case, trailing spaces); 12 names with extra spaces |
| `performance.xlsx` | 198 | `Employee_ID` (text), `Review_Date`, `Review_Score` (1–5) | 8 employees reviewed twice; 6 missing scores; 5 reviews for former employees (IDs 1250–1254); 15 employees without a review |

## D.10 Support Tickets (Chapter 9)

Synthetic tickets written by the 59 Chinook customers in 2013, generated by `data_ch09.py` (seed 2026) and loaded into MySQL in the Trino lab (`support.support.tickets`); also available as `chapter09/trino-lab/data/tickets.csv`.

| Column | Meaning |
|---|---|
| `ticket_id` | Ticket identifier (1 to 300) |
| `customer_id` | Chinook customer (all 59 customers have at least one ticket) |
| `opened_at` | Date and time the ticket was opened (3 January to 30 December 2013) |
| `channel` | email (149), chat (98), phone (53) |
| `language` | en (251), pt (20), fr (16), de (13) |
| `body` | Text written by the customer; 19 tickets contain an email address or a phone number |
| `resolution_hours` | Time to resolve the ticket (average 41.5 hours) |

**Labels (instructors only).** `tickets_labels.csv` gives a category (Technical 95, Billing 89, Catalog 42, Account 39, Praise 35) and a sentiment (negative 132, neutral 107, positive 35, mixed 26) for each ticket, used to measure AI functions in Workshop 9.5. It is distributed during the workshop, not before.

## D.11 BrightMart (Chapters 10 and 11)

A fictional retailer with 200 stores, generated in Databricks by `chapter10/brightmart_setup.sql` with deterministic Spark SQL functions, so that every student obtains exactly the same 20 million rows (Appendix A, Section A.9).

| Table | Rows | Columns |
|---|---|---|
| `workspace.brightmart.stores` | 200 | `store_id`, `region` (North, South, East, West, Central), `store_type` (Mall 64, Street 62, Outlet 74), `opened_on` |
| `workspace.brightmart.products` | 2,000 | `product_id`, `category` (8 categories), `unit_price` |
| `workspace.brightmart.store_targets` | 400 | `store_id`, `year` (2024, 2025), `revenue_target` — one row per store **and** year |
| `workspace.brightmart.sales` | 20,000,000 | `sale_id`, `sale_date` (2024–2025), `store_id`, `product_id`, `channel` (Store, Online), `quantity` (negative = return), `discount` |

**Known issues (deliberate).** 9,913 lines without a store; 65 lines dated 2099-01-01 (placeholder); 709,548 return lines. The clean view `sales_clean` (Chapter 10, Section 10.6) keeps 19,990,022 lines and 1,753.79 million USD of net revenue. **Definitions:** net amount = quantity × unit price × (1 − discount); net revenue = sum of net amounts (discounts applied, returns deducted).

## D.12 Choosing a Dataset for Your Projects

The mid-term and final projects (Appendix E) let you choose your own data. A good project dataset:

- has a **documented source and licence** that allows your use (open-data portals, research repositories, Kaggle datasets with a clear licence);
- is **large enough** to be interesting (at least 1,000 rows for the mid-term project, 5,000 for the final project) and small enough to handle with the tools of the course;
- has a **data dictionary**, or columns whose meaning you can document yourself;
- contains **no personal data** about identifiable people, unless it is properly anonymized and allowed by its terms;
- supports a **business question** someone would care about.

Good sources: the open-data portals of the City of New York, Chicago, Montréal and Québec; Statistics Canada; data.gov; the UCI Machine Learning Repository; the sample catalogs of Databricks.

