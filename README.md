# 🎯 Decoding Customer Value

> **A data-driven customer intelligence framework for segmenting, scoring, and profiling high-value customers using Python, SQL, and Power BI.**


## 🧩 Problem Statement

Most businesses struggle to differentiate between customers who drive long-term revenue and those who are merely attracted by promotional incentives. Without a clear understanding of **customer value** and **customer loyalty**, marketing budgets are often spent uniformly which leads to discounting to loyal customers who would purchase anyway and failing to invest in genuinely high-potential segments.

**The core challenge is threefold:**

1. **How do we quantify customer value and loyalty** from transactional data in a way that is interpretable and actionable?
2. **How do we segment the customer base** into distinct groups that warrant different marketing and retention strategies?
3. **Who is the ideal customer**, and where (geographically, demographically, categorically) do they concentrate?

This project addresses these questions by building a complete analytics pipeline — from raw data cleaning to composite scoring, SQL-driven analysis, interactive dashboards, and strategic deliverables to **decode customer value** and provide a roadmap for data-informed decision-making.

## 🎯 Objectives

- Clean and standardize raw e-commerce customer data.
- Engineer composite **Loyalty Score** and **Value Score** metrics from multiple behavioral signals.
- Segment customers into four actionable types: **Champions**, **At-Risk Premiums**, **Growth Loyalists**, and **Low Engagement**.
- Perform deep-dive analysis across **segmentation**, **geography**, **demographics**, and **product categories** using SQL.
- Build an interactive **Power BI dashboard** for stakeholder consumption.
- Deliver an **Ideal Customer Profile (ICP)**, strategic recommendations, and a **promo sunset plan**.

## 📊 Dataset Overview

| Property | Detail |
|---|---|
| **Records** | 3,900 customers |
| **Original Columns** | 18 |
| **Engineered Columns** | 18 additional (36 total) |
| **Source** | E-commerce customer purchase dataset |

### Original Features

| Column | Type | Description |
|---|---|---|
| `customer_id` | Integer | Unique customer identifier |
| `age` | Integer | Customer age (18–70) |
| `gender` | Text | Male / Female |
| `item_purchased` | Text | Specific product purchased (25 unique items) |
| `category` | Text | Product category (Clothing, Footwear, Outerwear, Accessories) |
| `purchase_amount` | Integer | Transaction amount in USD ($20–$100) |
| `location` | Text | U.S. state (50 states) |
| `size` | Text | Product size (S, M, L, XL) |
| `color` | Text | Product color (25 unique colors) |
| `season` | Text | Season of purchase (Spring, Summer, Fall, Winter) |
| `review_rating` | Float | Customer review rating (2.5–5.0) |
| `subscription_status` | Text | Active subscription (Yes / No) |
| `shipping_type` | Text | Shipping method (6 types) |
| `discount_applied` | Text | Discount used (Yes / No) |
| `promo_code_used` | Text | Promo code used (Yes / No) |
| `previous_purchases` | Integer | Historical purchase count (1–50) |
| `payment_method` | Text | Payment type (6 methods) |
| `purchase_frequency` | Text | Purchase cadence (Weekly to Annually) |

## 🔬 Our Approach

The project follows a rigorous, **five-step analytical pipeline** — each stage building on the previous one to transform raw transactional data into strategic intelligence.

### Step 1 — Data Cleaning

> **Notebook:** [`notebooks/01_data_cleaning.ipynb`](notebooks/01_data_cleaning.ipynb)
> **Output:** [`data/cleaned_customer_data.csv`](data/cleaned_customer_data.csv)

This step prepared the raw dataset for downstream analysis by addressing quality issues.

| Task | Detail |
|---|---|
| **Load & Inspect** | Loaded the raw `Dataset.csv` (3,900 rows × 18 columns). Inspected structure with `df.info()` and `df.describe()`. |
| **Handle Missing Values** | Identified 37 missing values in `Review Rating`. Imputed them with the **median** (3.8) to preserve distribution shape. |
| **Check for Duplicates** | Verified **zero duplicate rows** — no deduplication needed. |
| **Examine Categorical Values** | Inspected unique values across all 13 categorical columns to identify inconsistencies. |
| **Standardize Labels** | Merged synonymous purchase frequency labels: `"Every 3 Months"` → `"Quarterly"` and `"Fortnightly"` → `"Bi-Weekly"`, reducing from 7 to 5 clean categories. |
| **Rename Columns** | Converted all column names to consistent **snake_case** (e.g., `"Purchase Amount (USD)"` → `"purchase_amount"`, `"Frequency of Purchases"` → `"purchase_frequency"`). |
| **Export** | Saved the cleaned dataset to `cleaned_customer_data.csv` for use in feature engineering. |

### Step 2 — Feature Engineering

> **Notebook:** [`notebooks/02_feature_engineering.ipynb`](notebooks/02_feature_engineering.ipynb)
> **Output:** [`data/customer_data_with_features.csv`](data/customer_data_with_features.csv)

This is the analytical core of the project, where raw attributes were transformed into composite scores and customer segments.

#### 2a. Repeat Purchase Tiering

Binned `previous_purchases` (range: 1–50) into four quartile-based tiers using `pd.qcut`:

| Tier | Range | Count |
|---|---|---|
| Low | 1–13 | 1,014 |
| Medium | 14–25 | 951 |
| High | 26–38 | 1,007 |
| Very High | 39–50 | 928 |

#### 2b. Purchase Frequency Scoring

Mapped the categorical `purchase_frequency` to a numeric scale reflecting purchase cadence:

| Frequency | Score |
|---|---|
| Annually | 1 |
| Quarterly | 2 |
| Monthly | 3 |
| Bi-Weekly | 4 |
| Weekly | 5 |

#### 2c. Promotional Dependency Scoring

Created binary indicators for promotional behavior:
- `promo_dependency_score`: 1 if promo code was used, 0 otherwise.
- `promo_independence`: Inverse of dependency (`1 - promo_dependency_score`). Rewards customers who purchase **without** promotional incentives.

The data reveals that **57% of customers are promo-independent** (no discount/promo), while **43% are promo-dependent**.

#### 2d. Subscription Status Scoring

Converted subscription status to binary: `Yes` → 1, `No` → 0.
Only **27% of customers** hold active subscriptions.

#### 2e. Loyalty Score Computation

Computed a **weighted composite Loyalty Score** from four behavioral components:

$$\text{Loyalty Score} = 0.35 \times R + 0.20 \times F + 0.10 \times S + 0.35 \times P$$

| Component | Weight | Description |
|---|---|---|
| **R** — Repeat Purchase Score | 35% | Tier-based repeat purchase level (1–4) |
| **F** — Purchase Frequency Score | 20% | How often the customer buys (1–5) |
| **S** — Subscription Status Score | 10% | Active subscription indicator (0–1) |
| **P** — Promo Independence | 35% | Purchases without promotional reliance (0–1) |

The raw score was **min-max normalized to a 0–100 scale** and then bucketed into quartile-based **loyalty segments**: `low`, `medium`, `high`, `very high`.

#### 2f. Customer Value Score Computation

Computed a **weighted composite Value Score** from six normalized components:

$$\text{Value Score} = 0.30A + 0.25R + 0.15F + 0.10P + 0.10V + 0.10S$$

| Component | Weight | Description |
|---|---|---|
| **A** — Purchase Amount (normalized) | 30% | Spending level per transaction |
| **R** — Repeat Purchase Score (normalized) | 25% | Repeat purchase tier |
| **F** — Purchase Frequency Score (normalized) | 15% | Purchase cadence |
| **P** — Promo Independence (normalized) | 10% | Non-promotional purchasing |
| **V** — Review Rating (normalized) | 10% | Customer satisfaction signal |
| **S** — Subscription Score (normalized) | 10% | Subscription commitment |

The value score was scaled to 0–100 and segmented into quartiles: `low`, `medium`, `high`, `very high`.

#### 2g. Customer Type Classification

Combined the value and loyalty segments into a **2×2 matrix** to create four distinct customer types:

| Value \ Loyalty | High/Very High Loyalty | Low/Medium Loyalty |
|---|---|---|
| **High/Very High Value** | 🏆 **Champions** (1,469 — 37.67%) | ⚠️ **At-Risk Premiums** (478 — 12.26%) |
| **Low/Medium Value** | 📈 **Growth Loyalists** (387 — 9.92%) | 🔻 **Low Engagement** (1,566 — 40.15%) |

#### 2h. Age Group Binning

Created demographic age bands for analysis:

| Age Group | Range |
|---|---|
| 18–25 | Young adults |
| 26–35 | Early career |
| 36–45 | Mid-career |
| 46–55 | Established |
| 56–65 | Pre-retirement |
| 65+ | Seniors |

### Step 3 — SQL-Based Analysis

> **Setup:** [`sql/sql_setup.py`](sql/sql_setup.py) — Loads the feature-engineered CSV into a SQLite database (`customers.db`).
> **Queries:** [`sql/queries/`](sql/queries/) — Five targeted SQL scripts.
> **Results:** [`sql/sql_query_results.md`](sql/sql_query_results.md) — Full tabulated query outputs.

The SQL layer enabled structured, repeatable deep-dive analysis across five dimensions:

| Script | Focus Area | Key Queries |
|---|---|---|
| [`01_segmentation.sql`](sql/queries/01_segmentation.sql) | **Customer Segmentation** | Distribution of customer types; avg value/loyalty/purchases by segment |
| [`02_geography.sql`](sql/queries/02_geography.sql) | **Geographic Analysis** | Customer quality by state; Champion concentration by location |
| [`03_demographics.sql`](sql/queries/03_demographics.sql) | **Demographic Analysis** | Segment distribution by age group & gender; age-gender cross-tabulations |
| [`04_category.sql`](sql/queries/04_category.sql) | **Product Category Analysis** | Champion % and Low Engagement % by product; avg repeat purchases by item |
| [`05_customer_profile.sql`](sql/queries/05_customer_profile.sql) | **Ideal Customer Profile** | Champion demographics, geographic distribution, category preferences, payment & shipping profiles; Champions vs Low Engagement comparison |

### Step 4 — Dashboard & Visualization

> **File:** [`dashboard/dashboard.pbix`](dashboard/dashboard.pbix)

An interactive **Power BI dashboard** was built to visualize key metrics and enable self-service exploration by stakeholders. The dashboard surfaces segmentation distributions, geographic heatmaps, demographic breakdowns, and category performance.

### Step 5 — Insight Synthesis & Deliverables

> **Folder:** [`deliverables/`](deliverables/)

The analytical findings were synthesized into four executive-ready deliverables:

| Deliverable                                                             | Description                                                                                                                   |
| -------------------------------------------------------------------------| -------------------------------------------------------------------------------------------------------------------------------|
| [`insights.md`](deliverables/insights.md)                               | Comprehensive written analysis covering segmentation, geography, demographics, categories, ICP, and strategic recommendations |
| [`executive_summary.pdf`](deliverables/executive_summary.pdf)           | High-level one-pager for leadership with key numbers and action items                                                         |
| [`ideal_customer_profile.pdf`](deliverables/ideal_customer_profile.pdf) | Detailed profile of the Champion customer archetype                                                                           |
| [`promo_sunset_plan.pdf`](deliverables/promo_sunset_plan.pdf)           | Strategic plan for gradually reducing promotional dependency among high-value segments                                        |

## 📌 Key Conclusions

### 1. The Customer Base Is Highly Polarized

The two largest segments are **Champions (37.7%)** and **Low Engagement (40.1%)**, revealing a nearly even split between high-value and low-value customers. The mid-tier segments — **At-Risk Premiums (12.3%)** and **Growth Loyalists (9.9%)** — represent critical intervention opportunities.

### 2. Repeat Purchase Behavior Is the Strongest Differentiator

Champions average **37.2 previous purchases** vs. **14.3 for Low Engagement** — a 2.6× gap. This confirms that **retention and re-engagement drive customer value** more than any single transaction metric.

| Segment | Avg Value Score | Avg Loyalty Score | Avg Previous Purchases |
|---|---|---|---|
| Champions | 63.46 | 73.12 | 37.22 |
| Growth Loyalists | 44.49 | 63.39 | 31.38 |
| At-Risk Premiums | 55.91 | 42.37 | 20.37 |
| Low Engagement | 36.56 | 31.41 | 14.25 |

### 3. Female Customers Are the Most Valuable Cohort

Female customers outperform male customers on **every major metric**:
- **Champion rate**: 43.6% vs. 34.9%
- **Avg Value Score**: 51.33 vs. 49.15
- **Avg Loyalty Score**: 56.73 vs. 49.25

### 4. Geography Reveals Organic Brand Strength

States with the highest Champion concentrations represent **organic brand affinity**, not just volume:
- 🏆 **Hawaii (55.4%)**, **Iowa (50.7%)**, **Pennsylvania (50.0%)**, **Wyoming (49.3%)**, **Alabama (48.3%)**
- ⚠️ Weakest: **Oklahoma (26.7%)**, **Wisconsin (28.0%)**, **South Carolina (29.0%)**

### 5. Product Categories Split Into Retention vs. Acquisition Channels

- **Retention products** (high Champion %): Boots (46.5%), Jewelry (43.9%), Sneakers (41.4%), Sweaters (40.9%)
- **Acquisition products** (high Low Engagement %): Jeans (53.2%), Jackets (47.2%), Pants (45.6%)

### 6. The Ideal Customer Profile

The highest-value customer archetype is:
- **Female**, aged **46–65**
- **35+ previous purchases**, loyalty score **>70**, value score **>60**
- Frequently purchases **Jewelry, Boots, Sweaters, and Scarves**
- Located in **Hawaii, Pennsylvania, Iowa, Alabama, or Wyoming**
- Purchases **without reliance on promotions**

### 7. Strategic Imperative: Reduce Discount Dependency

The business is not solely dependent on promotions — a substantial Champion segment already exists organically. However, the equally large Low Engagement segment suggests that **indiscriminate discounting erodes customer quality**. Future growth should focus on:

1. **Phasing out discounts** for Champions and Growth Loyalists (who don't need them)
2. **Personalized retention campaigns** for At-Risk Premiums
3. **Expanding acquisition** in high-quality geographies
4. **Category-specific marketing** — retention campaigns for Jewelry/Boots, acquisition campaigns for Jeans/Jackets


## 🛠️ Tech Stack

| Tool                     | Purpose                             |
| --------------------------| -------------------------------------|
| **Python**               | Data cleaning & feature engineering |
| **pandas**               | Data manipulation & transformation  |
| **matplotlib / seaborn** | Exploratory data visualization      |
| **SQ**                   | Querying of Structured Data         |
| **Power BI**             | Interactive dashboard               |
| **Google Colab**         | Notebook execution environment      |


