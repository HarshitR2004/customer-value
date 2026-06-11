# SQL Query Results

## queries/01_segmentation.sql
### Query 1
Rows: 15

| value_segment | loyalty_segment | customer_count |
| --- | --- | --- |
| low | low | 621 |
| very high | very high | 589 |
| medium | medium | 336 |
| high | high | 308 |
| low | medium | 305 |
| medium | low | 304 |
| high | medium | 299 |
| very high | high | 289 |
| high | very high | 283 |
| medium | high | 257 |
| very high | medium | 89 |
| high | low | 86 |
| medium | very high | 77 |
| low | high | 53 |
| very high | low | 4 |

### Query 2
Rows: 4

| customer_type | customer_count | percentage_of_customers |
| --- | --- | --- |
| low_engagement | 1566 | 40.15 |
| champions | 1469 | 37.67 |
| at_risk_premiums | 478 | 12.26 |
| growth_loyalists | 387 | 9.92 |

### Query 3
Rows: 4

| customer_type | avg_value_score | avg_loyalty_score |
| --- | --- | --- |
| champions | 63.46 | 73.12 |
| at_risk_premiums | 55.91 | 42.37 |
| growth_loyalists | 44.49 | 63.39 |
| low_engagement | 36.56 | 31.41 |

### Query 4
Rows: 4

| customer_type | avg_previous_purchases |
| --- | --- |
| champions | 37.22 |
| growth_loyalists | 31.38 |
| at_risk_premiums | 20.37 |
| low_engagement | 14.25 |


## queries/02_geography.sql
### Query 1
Rows: 50

| location | customer_count | customer_percentage |
| --- | --- | --- |
| Montana | 96 | 2.46 |
| California | 95 | 2.44 |
| Idaho | 93 | 2.38 |
| Illinois | 92 | 2.36 |
| Alabama | 89 | 2.28 |
| Minnesota | 88 | 2.26 |
| New York | 87 | 2.23 |
| Nevada | 87 | 2.23 |
| Nebraska | 87 | 2.23 |
| Maryland | 86 | 2.21 |
| Delaware | 86 | 2.21 |
| Vermont | 85 | 2.18 |
| Louisiana | 84 | 2.15 |
| North Dakota | 83 | 2.13 |
| West Virginia | 81 | 2.08 |
| New Mexico | 81 | 2.08 |
| Missouri | 81 | 2.08 |
| Mississippi | 80 | 2.05 |
| Kentucky | 79 | 2.03 |
| Indiana | 79 | 2.03 |
| Georgia | 79 | 2.03 |
| Arkansas | 79 | 2.03 |
| North Carolina | 78 | 2.0 |
| Connecticut | 78 | 2.0 |
| Virginia | 77 | 1.97 |
| Texas | 77 | 1.97 |
| Tennessee | 77 | 1.97 |
| Ohio | 77 | 1.97 |
| Maine | 77 | 1.97 |
| South Carolina | 76 | 1.95 |
| Wisconsin | 75 | 1.92 |
| Oklahoma | 75 | 1.92 |
| Colorado | 75 | 1.92 |
| Pennsylvania | 74 | 1.9 |
| Oregon | 74 | 1.9 |
| Washington | 73 | 1.87 |
| Michigan | 73 | 1.87 |
| Massachusetts | 72 | 1.85 |
| Alaska | 72 | 1.85 |
| Wyoming | 71 | 1.82 |
| Utah | 71 | 1.82 |
| New Hampshire | 71 | 1.82 |
| South Dakota | 70 | 1.79 |
| Iowa | 69 | 1.77 |
| Florida | 68 | 1.74 |
| New Jersey | 67 | 1.72 |
| Hawaii | 65 | 1.67 |
| Arizona | 65 | 1.67 |
| Rhode Island | 63 | 1.62 |
| Kansas | 63 | 1.62 |

### Query 2
Rows: 50

| location | avg_value_score | avg_loyalty_score |
| --- | --- | --- |
| Alaska | 55.08 | 56.25 |
| Arizona | 54.71 | 56.33 |
| Pennsylvania | 54.26 | 55.13 |
| Wyoming | 52.31 | 55.73 |
| Hawaii | 52.13 | 58.25 |
| Nevada | 51.95 | 52.25 |
| Alabama | 51.93 | 56.41 |
| Tennessee | 51.52 | 54.49 |
| Iowa | 51.47 | 53.49 |
| Illinois | 51.35 | 54.97 |
| Utah | 51.15 | 52.05 |
| Arkansas | 51.02 | 53.4 |
| Washington | 50.97 | 50.47 |
| Virginia | 50.94 | 50.92 |
| Missouri | 50.83 | 53.79 |
| New Mexico | 50.62 | 51.68 |
| North Carolina | 50.61 | 52.24 |
| Michigan | 50.57 | 51.09 |
| Mississippi | 50.41 | 52.07 |
| Georgia | 50.08 | 53.28 |
| Ohio | 50.06 | 51.45 |
| Kentucky | 50.03 | 54.32 |
| West Virginia | 49.91 | 48.71 |
| Montana | 49.87 | 50.76 |
| New York | 49.84 | 51.78 |
| Minnesota | 49.78 | 53.69 |
| Rhode Island | 49.58 | 49.53 |
| Massachusetts | 49.56 | 50.35 |
| New Hampshire | 49.29 | 51.51 |
| Indiana | 49.28 | 51.58 |
| South Dakota | 49.27 | 50.39 |
| California | 49.27 | 49.98 |
| North Dakota | 49.16 | 47.54 |
| Nebraska | 48.97 | 49.9 |
| Louisiana | 48.94 | 51.16 |
| Maryland | 48.82 | 52.91 |
| Oregon | 48.64 | 52.03 |
| Idaho | 48.53 | 49.41 |
| Texas | 48.5 | 48.29 |
| Florida | 48.28 | 50.94 |
| South Carolina | 48.2 | 47.73 |
| Delaware | 48.11 | 50.5 |
| Vermont | 47.93 | 49.87 |
| Colorado | 47.88 | 50.06 |
| Maine | 47.71 | 49.03 |
| Oklahoma | 47.68 | 48.76 |
| New Jersey | 47.64 | 49.8 |
| Kansas | 47.64 | 52.52 |
| Connecticut | 46.61 | 49.97 |
| Wisconsin | 44.56 | 44.79 |

### Query 3
Rows: 200

| location | customer_type | customer_count | customer_percentage |
| --- | --- | --- | --- |
| Alabama | champions | 43 | 48.31 |
| Alabama | low_engagement | 29 | 32.58 |
| Alabama | growth_loyalists | 9 | 10.11 |
| Alabama | at_risk_premiums | 8 | 8.99 |
| Alaska | champions | 33 | 45.83 |
| Alaska | at_risk_premiums | 18 | 25.0 |
| Alaska | low_engagement | 16 | 22.22 |
| Alaska | growth_loyalists | 5 | 6.94 |
| Arizona | champions | 30 | 46.15 |
| Arizona | low_engagement | 19 | 29.23 |
| Arizona | at_risk_premiums | 11 | 16.92 |
| Arizona | growth_loyalists | 5 | 7.69 |
| Arkansas | champions | 36 | 45.57 |
| Arkansas | low_engagement | 25 | 31.65 |
| Arkansas | at_risk_premiums | 9 | 11.39 |
| Arkansas | growth_loyalists | 9 | 11.39 |
| California | low_engagement | 39 | 41.05 |
| California | champions | 33 | 34.74 |
| California | at_risk_premiums | 13 | 13.68 |
| California | growth_loyalists | 10 | 10.53 |
| Colorado | low_engagement | 36 | 48.0 |
| Colorado | champions | 27 | 36.0 |
| Colorado | growth_loyalists | 9 | 12.0 |
| Colorado | at_risk_premiums | 3 | 4.0 |
| Connecticut | low_engagement | 33 | 42.31 |
| Connecticut | champions | 29 | 37.18 |
| Connecticut | at_risk_premiums | 8 | 10.26 |
| Connecticut | growth_loyalists | 8 | 10.26 |
| Delaware | low_engagement | 34 | 39.53 |
| Delaware | champions | 28 | 32.56 |
| Delaware | at_risk_premiums | 13 | 15.12 |
| Delaware | growth_loyalists | 11 | 12.79 |
| Florida | low_engagement | 30 | 44.12 |
| Florida | champions | 22 | 32.35 |
| Florida | growth_loyalists | 11 | 16.18 |
| Florida | at_risk_premiums | 5 | 7.35 |
| Georgia | low_engagement | 34 | 43.04 |
| Georgia | champions | 31 | 39.24 |
| Georgia | growth_loyalists | 8 | 10.13 |
| Georgia | at_risk_premiums | 6 | 7.59 |
| Hawaii | champions | 36 | 55.38 |
| Hawaii | low_engagement | 17 | 26.15 |
| Hawaii | growth_loyalists | 9 | 13.85 |
| Hawaii | at_risk_premiums | 3 | 4.62 |
| Idaho | low_engagement | 40 | 43.01 |
| Idaho | champions | 29 | 31.18 |
| Idaho | at_risk_premiums | 13 | 13.98 |
| Idaho | growth_loyalists | 11 | 11.83 |
| Illinois | champions | 38 | 41.3 |
| Illinois | low_engagement | 37 | 40.22 |
| Illinois | at_risk_premiums | 9 | 9.78 |
| Illinois | growth_loyalists | 8 | 8.7 |
| Indiana | low_engagement | 36 | 45.57 |
| Indiana | champions | 30 | 37.97 |
| Indiana | growth_loyalists | 7 | 8.86 |
| Indiana | at_risk_premiums | 6 | 7.59 |
| Iowa | champions | 35 | 50.72 |
| Iowa | low_engagement | 22 | 31.88 |
| Iowa | at_risk_premiums | 6 | 8.7 |
| Iowa | growth_loyalists | 6 | 8.7 |
| Kansas | low_engagement | 32 | 50.79 |
| Kansas | champions | 19 | 30.16 |
| Kansas | at_risk_premiums | 8 | 12.7 |
| Kansas | growth_loyalists | 4 | 6.35 |
| Kentucky | low_engagement | 36 | 45.57 |
| Kentucky | champions | 28 | 35.44 |
| Kentucky | growth_loyalists | 11 | 13.92 |
| Kentucky | at_risk_premiums | 4 | 5.06 |
| Louisiana | low_engagement | 34 | 40.48 |
| Louisiana | champions | 30 | 35.71 |
| Louisiana | growth_loyalists | 12 | 14.29 |
| Louisiana | at_risk_premiums | 8 | 9.52 |
| Maine | low_engagement | 35 | 45.45 |
| Maine | champions | 27 | 35.06 |
| Maine | at_risk_premiums | 12 | 15.58 |
| Maine | growth_loyalists | 3 | 3.9 |
| Maryland | champions | 32 | 37.21 |
| Maryland | low_engagement | 32 | 37.21 |
| Maryland | growth_loyalists | 12 | 13.95 |
| Maryland | at_risk_premiums | 10 | 11.63 |
| Massachusetts | low_engagement | 26 | 36.11 |
| Massachusetts | champions | 25 | 34.72 |
| Massachusetts | at_risk_premiums | 11 | 15.28 |
| Massachusetts | growth_loyalists | 10 | 13.89 |
| Michigan | champions | 31 | 42.47 |
| Michigan | low_engagement | 24 | 32.88 |
| Michigan | at_risk_premiums | 11 | 15.07 |
| Michigan | growth_loyalists | 7 | 9.59 |
| Minnesota | champions | 38 | 43.18 |
| Minnesota | low_engagement | 34 | 38.64 |
| Minnesota | growth_loyalists | 10 | 11.36 |
| Minnesota | at_risk_premiums | 6 | 6.82 |
| Mississippi | low_engagement | 33 | 41.25 |
| Mississippi | champions | 32 | 40.0 |
| Mississippi | at_risk_premiums | 11 | 13.75 |
| Mississippi | growth_loyalists | 4 | 5.0 |
| Missouri | champions | 33 | 40.74 |
| Missouri | low_engagement | 26 | 32.1 |
| Missouri | at_risk_premiums | 11 | 13.58 |
| Missouri | growth_loyalists | 11 | 13.58 |
| Montana | low_engagement | 41 | 42.71 |
| Montana | champions | 33 | 34.38 |
| Montana | at_risk_premiums | 11 | 11.46 |
| Montana | growth_loyalists | 11 | 11.46 |
| Nebraska | low_engagement | 35 | 40.23 |
| Nebraska | champions | 30 | 34.48 |
| Nebraska | at_risk_premiums | 13 | 14.94 |
| Nebraska | growth_loyalists | 9 | 10.34 |
| Nevada | champions | 38 | 43.68 |
| Nevada | low_engagement | 29 | 33.33 |
| Nevada | at_risk_premiums | 14 | 16.09 |
| Nevada | growth_loyalists | 6 | 6.9 |
| New Hampshire | low_engagement | 27 | 38.03 |
| New Hampshire | champions | 25 | 35.21 |
| New Hampshire | growth_loyalists | 11 | 15.49 |
| New Hampshire | at_risk_premiums | 8 | 11.27 |
| New Jersey | low_engagement | 30 | 44.78 |
| New Jersey | champions | 22 | 32.84 |
| New Jersey | at_risk_premiums | 10 | 14.93 |
| New Jersey | growth_loyalists | 5 | 7.46 |
| New Mexico | low_engagement | 34 | 41.98 |
| New Mexico | champions | 30 | 37.04 |
| New Mexico | at_risk_premiums | 10 | 12.35 |
| New Mexico | growth_loyalists | 7 | 8.64 |
| New York | low_engagement | 38 | 43.68 |
| New York | champions | 32 | 36.78 |
| New York | at_risk_premiums | 9 | 10.34 |
| New York | growth_loyalists | 8 | 9.2 |
| North Carolina | champions | 32 | 41.03 |
| North Carolina | low_engagement | 31 | 39.74 |
| North Carolina | at_risk_premiums | 10 | 12.82 |
| North Carolina | growth_loyalists | 5 | 6.41 |
| North Dakota | low_engagement | 40 | 48.19 |
| North Dakota | champions | 25 | 30.12 |
| North Dakota | at_risk_premiums | 10 | 12.05 |
| North Dakota | growth_loyalists | 8 | 9.64 |
| Ohio | low_engagement | 32 | 41.56 |
| Ohio | champions | 29 | 37.66 |
| Ohio | at_risk_premiums | 11 | 14.29 |
| Ohio | growth_loyalists | 5 | 6.49 |
| Oklahoma | low_engagement | 31 | 41.33 |
| Oklahoma | champions | 20 | 26.67 |
| Oklahoma | at_risk_premiums | 12 | 16.0 |
| Oklahoma | growth_loyalists | 12 | 16.0 |
| Oregon | low_engagement | 36 | 48.65 |
| Oregon | champions | 31 | 41.89 |
| Oregon | at_risk_premiums | 4 | 5.41 |
| Oregon | growth_loyalists | 3 | 4.05 |
| Pennsylvania | champions | 37 | 50.0 |
| Pennsylvania | low_engagement | 23 | 31.08 |
| Pennsylvania | at_risk_premiums | 10 | 13.51 |
| Pennsylvania | growth_loyalists | 4 | 5.41 |
| Rhode Island | low_engagement | 32 | 50.79 |
| Rhode Island | champions | 19 | 30.16 |
| Rhode Island | at_risk_premiums | 6 | 9.52 |
| Rhode Island | growth_loyalists | 6 | 9.52 |
| South Carolina | low_engagement | 35 | 46.05 |
| South Carolina | champions | 22 | 28.95 |
| South Carolina | at_risk_premiums | 11 | 14.47 |
| South Carolina | growth_loyalists | 8 | 10.53 |
| South Dakota | low_engagement | 32 | 45.71 |
| South Dakota | champions | 23 | 32.86 |
| South Dakota | at_risk_premiums | 9 | 12.86 |
| South Dakota | growth_loyalists | 6 | 8.57 |
| Tennessee | champions | 32 | 41.56 |
| Tennessee | low_engagement | 29 | 37.66 |
| Tennessee | at_risk_premiums | 9 | 11.69 |
| Tennessee | growth_loyalists | 7 | 9.09 |
| Texas | low_engagement | 35 | 45.45 |
| Texas | champions | 26 | 33.77 |
| Texas | at_risk_premiums | 10 | 12.99 |
| Texas | growth_loyalists | 6 | 7.79 |
| Utah | low_engagement | 28 | 39.44 |
| Utah | champions | 27 | 38.03 |
| Utah | at_risk_premiums | 11 | 15.49 |
| Utah | growth_loyalists | 5 | 7.04 |
| Vermont | low_engagement | 39 | 45.88 |
| Vermont | champions | 28 | 32.94 |
| Vermont | growth_loyalists | 11 | 12.94 |
| Vermont | at_risk_premiums | 7 | 8.24 |
| Virginia | low_engagement | 27 | 35.06 |
| Virginia | champions | 26 | 33.77 |
| Virginia | at_risk_premiums | 16 | 20.78 |
| Virginia | growth_loyalists | 8 | 10.39 |
| Washington | low_engagement | 32 | 43.84 |
| Washington | champions | 26 | 35.62 |
| Washington | at_risk_premiums | 13 | 17.81 |
| Washington | growth_loyalists | 2 | 2.74 |
| West Virginia | low_engagement | 30 | 37.04 |
| West Virginia | champions | 25 | 30.86 |
| West Virginia | at_risk_premiums | 14 | 17.28 |
| West Virginia | growth_loyalists | 12 | 14.81 |
| Wisconsin | low_engagement | 40 | 53.33 |
| Wisconsin | champions | 21 | 28.0 |
| Wisconsin | at_risk_premiums | 8 | 10.67 |
| Wisconsin | growth_loyalists | 6 | 8.0 |
| Wyoming | champions | 35 | 49.3 |
| Wyoming | low_engagement | 21 | 29.58 |
| Wyoming | at_risk_premiums | 9 | 12.68 |
| Wyoming | growth_loyalists | 6 | 8.45 |

### Query 4
Rows: 50

| location | champions_pct |
| --- | --- |
| Hawaii | 55.38 |
| Iowa | 50.72 |
| Pennsylvania | 50.0 |
| Wyoming | 49.3 |
| Alabama | 48.31 |
| Arizona | 46.15 |
| Alaska | 45.83 |
| Arkansas | 45.57 |
| Nevada | 43.68 |
| Minnesota | 43.18 |
| Michigan | 42.47 |
| Oregon | 41.89 |
| Tennessee | 41.56 |
| Illinois | 41.3 |
| North Carolina | 41.03 |
| Missouri | 40.74 |
| Mississippi | 40.0 |
| Georgia | 39.24 |
| Utah | 38.03 |
| Indiana | 37.97 |
| Ohio | 37.66 |
| Maryland | 37.21 |
| Connecticut | 37.18 |
| New Mexico | 37.04 |
| New York | 36.78 |
| Colorado | 36.0 |
| Louisiana | 35.71 |
| Washington | 35.62 |
| Kentucky | 35.44 |
| New Hampshire | 35.21 |
| Maine | 35.06 |
| California | 34.74 |
| Massachusetts | 34.72 |
| Nebraska | 34.48 |
| Montana | 34.38 |
| Virginia | 33.77 |
| Texas | 33.77 |
| Vermont | 32.94 |
| South Dakota | 32.86 |
| New Jersey | 32.84 |
| Delaware | 32.56 |
| Florida | 32.35 |
| Idaho | 31.18 |
| West Virginia | 30.86 |
| Rhode Island | 30.16 |
| Kansas | 30.16 |
| North Dakota | 30.12 |
| South Carolina | 28.95 |
| Wisconsin | 28.0 |
| Oklahoma | 26.67 |


## queries/03_demographics.sql
### Query 1
Rows: 6

| age_group | customer_count | customer_percentage |
| --- | --- | --- |
| 46-55 | 753 | 19.31 |
| 56-65 | 750 | 19.23 |
| 26-35 | 742 | 19.03 |
| 36-45 | 729 | 18.69 |
| 18-25 | 571 | 14.64 |
| 65+ | 355 | 9.1 |

### Query 2
Rows: 2

| gender | customer_count | customer_percentage |
| --- | --- | --- |
| Male | 2652 | 68.0 |
| Female | 1248 | 32.0 |

### Query 3
Rows: 24

| age_group | customer_type | customer_count | customer_percentage |
| --- | --- | --- | --- |
| 18-25 | low_engagement | 250 | 43.78 |
| 18-25 | champions | 202 | 35.38 |
| 18-25 | at_risk_premiums | 73 | 12.78 |
| 18-25 | growth_loyalists | 46 | 8.06 |
| 26-35 | low_engagement | 299 | 40.3 |
| 26-35 | champions | 279 | 37.6 |
| 26-35 | at_risk_premiums | 87 | 11.73 |
| 26-35 | growth_loyalists | 77 | 10.38 |
| 36-45 | low_engagement | 298 | 40.88 |
| 36-45 | champions | 264 | 36.21 |
| 36-45 | at_risk_premiums | 98 | 13.44 |
| 36-45 | growth_loyalists | 69 | 9.47 |
| 46-55 | champions | 298 | 39.58 |
| 46-55 | low_engagement | 284 | 37.72 |
| 46-55 | at_risk_premiums | 93 | 12.35 |
| 46-55 | growth_loyalists | 78 | 10.36 |
| 56-65 | champions | 291 | 38.8 |
| 56-65 | low_engagement | 291 | 38.8 |
| 56-65 | at_risk_premiums | 91 | 12.13 |
| 56-65 | growth_loyalists | 77 | 10.27 |
| 65+ | low_engagement | 144 | 40.56 |
| 65+ | champions | 135 | 38.03 |
| 65+ | growth_loyalists | 40 | 11.27 |
| 65+ | at_risk_premiums | 36 | 10.14 |

### Query 4
Rows: 8

| gender | customer_type | customer_count | customer_percentage |
| --- | --- | --- | --- |
| Female | champions | 544 | 43.59 |
| Female | low_engagement | 442 | 35.42 |
| Female | growth_loyalists | 139 | 11.14 |
| Female | at_risk_premiums | 123 | 9.86 |
| Male | low_engagement | 1124 | 42.38 |
| Male | champions | 925 | 34.88 |
| Male | at_risk_premiums | 355 | 13.39 |
| Male | growth_loyalists | 248 | 9.35 |

### Query 5
Rows: 6

| age_group | avg_value_score | avg_loyalty_score |
| --- | --- | --- |
| 46-55 | 50.75 | 52.59 |
| 56-65 | 49.83 | 52.04 |
| 36-45 | 49.65 | 51.64 |
| 26-35 | 49.65 | 51.56 |
| 65+ | 49.5 | 51.83 |
| 18-25 | 49.42 | 49.85 |

### Query 6
Rows: 2

| gender | avg_value_score | avg_loyalty_score |
| --- | --- | --- |
| Female | 51.33 | 56.73 |
| Male | 49.15 | 49.25 |

### Query 7
Rows: 6

| age_group | champions_pct |
| --- | --- |
| 46-55 | 39.58 |
| 56-65 | 38.8 |
| 65+ | 38.03 |
| 26-35 | 37.6 |
| 36-45 | 36.21 |
| 18-25 | 35.38 |

### Query 8
Rows: 2

| gender | champions_pct |
| --- | --- |
| Female | 43.59 |
| Male | 34.88 |

### Query 9
Rows: 12

| age_group | gender | customer_count | avg_value_score | avg_loyalty_score | champions_pct |
| --- | --- | --- | --- | --- | --- |
| 26-35 | Female | 242 | 52.88 | 58.21 | 47.11 |
| 56-65 | Female | 240 | 51.77 | 56.84 | 44.17 |
| 46-55 | Female | 246 | 50.27 | 55.89 | 43.09 |
| 36-45 | Female | 243 | 51.19 | 57.49 | 42.39 |
| 65+ | Female | 104 | 51.08 | 57.17 | 42.31 |
| 18-25 | Female | 173 | 50.39 | 54.36 | 41.04 |
| 46-55 | Male | 507 | 50.99 | 50.98 | 37.87 |
| 56-65 | Male | 510 | 48.91 | 49.79 | 36.27 |
| 65+ | Male | 251 | 48.84 | 49.61 | 36.25 |
| 36-45 | Male | 486 | 48.87 | 48.72 | 33.13 |
| 26-35 | Male | 500 | 48.09 | 48.35 | 33.0 |
| 18-25 | Male | 398 | 48.99 | 47.88 | 32.91 |


## queries/04_category.sql
### Query 1
Rows: 25

| item_purchased | customer_count | customer_percentage |
| --- | --- | --- |
| Pants | 171 | 4.38 |
| Jewelry | 171 | 4.38 |
| Blouse | 171 | 4.38 |
| Shirt | 169 | 4.33 |
| Dress | 166 | 4.26 |
| Sweater | 164 | 4.21 |
| Jacket | 163 | 4.18 |
| Sunglasses | 161 | 4.13 |
| Coat | 161 | 4.13 |
| Belt | 161 | 4.13 |
| Sandals | 160 | 4.1 |
| Socks | 159 | 4.08 |
| Skirt | 158 | 4.05 |
| Shorts | 157 | 4.03 |
| Scarf | 157 | 4.03 |
| Hat | 154 | 3.95 |
| Handbag | 153 | 3.92 |
| Hoodie | 151 | 3.87 |
| Shoes | 150 | 3.85 |
| T-shirt | 147 | 3.77 |
| Sneakers | 145 | 3.72 |
| Boots | 144 | 3.69 |
| Backpack | 143 | 3.67 |
| Gloves | 140 | 3.59 |
| Jeans | 124 | 3.18 |

### Query 2
Rows: 25

| item_purchased | avg_value_score | avg_loyalty_score |
| --- | --- | --- |
| Boots | 52.24 | 53.87 |
| Jewelry | 51.71 | 56.41 |
| Gloves | 51.1 | 53.02 |
| Shorts | 50.92 | 53.82 |
| Scarf | 50.8 | 52.72 |
| Dress | 50.75 | 51.22 |
| Shoes | 50.6 | 51.11 |
| Sunglasses | 50.39 | 52.63 |
| T-shirt | 50.35 | 50.56 |
| Sweater | 50.24 | 53.69 |
| Skirt | 50.24 | 52.83 |
| Shirt | 50.19 | 51.83 |
| Coat | 50.17 | 53.57 |
| Blouse | 50.11 | 52.61 |
| Sneakers | 49.74 | 51.36 |
| Hat | 49.74 | 49.97 |
| Backpack | 49.43 | 50.1 |
| Pants | 49.2 | 51.0 |
| Socks | 49.05 | 51.3 |
| Hoodie | 48.99 | 51.43 |
| Sandals | 48.82 | 50.94 |
| Handbag | 48.56 | 50.33 |
| Belt | 48.28 | 48.96 |
| Jacket | 47.3 | 49.09 |
| Jeans | 46.86 | 44.8 |

### Query 3
Rows: 100

| item_purchased | customer_type | customer_count | customer_percentage |
| --- | --- | --- | --- |
| Backpack | low_engagement | 61 | 42.66 |
| Backpack | champions | 48 | 33.57 |
| Backpack | growth_loyalists | 18 | 12.59 |
| Backpack | at_risk_premiums | 16 | 11.19 |
| Belt | low_engagement | 69 | 42.86 |
| Belt | champions | 46 | 28.57 |
| Belt | at_risk_premiums | 28 | 17.39 |
| Belt | growth_loyalists | 18 | 11.18 |
| Blouse | low_engagement | 64 | 37.43 |
| Blouse | champions | 62 | 36.26 |
| Blouse | at_risk_premiums | 23 | 13.45 |
| Blouse | growth_loyalists | 22 | 12.87 |
| Boots | champions | 67 | 46.53 |
| Boots | low_engagement | 49 | 34.03 |
| Boots | at_risk_premiums | 14 | 9.72 |
| Boots | growth_loyalists | 14 | 9.72 |
| Coat | low_engagement | 65 | 40.37 |
| Coat | champions | 64 | 39.75 |
| Coat | growth_loyalists | 17 | 10.56 |
| Coat | at_risk_premiums | 15 | 9.32 |
| Dress | low_engagement | 70 | 42.17 |
| Dress | champions | 65 | 39.16 |
| Dress | at_risk_premiums | 17 | 10.24 |
| Dress | growth_loyalists | 14 | 8.43 |
| Gloves | champions | 55 | 39.29 |
| Gloves | low_engagement | 50 | 35.71 |
| Gloves | at_risk_premiums | 21 | 15.0 |
| Gloves | growth_loyalists | 14 | 10.0 |
| Handbag | low_engagement | 71 | 46.41 |
| Handbag | champions | 63 | 41.18 |
| Handbag | growth_loyalists | 10 | 6.54 |
| Handbag | at_risk_premiums | 9 | 5.88 |
| Hat | low_engagement | 61 | 39.61 |
| Hat | champions | 56 | 36.36 |
| Hat | at_risk_premiums | 21 | 13.64 |
| Hat | growth_loyalists | 16 | 10.39 |
| Hoodie | low_engagement | 67 | 44.37 |
| Hoodie | champions | 56 | 37.09 |
| Hoodie | at_risk_premiums | 15 | 9.93 |
| Hoodie | growth_loyalists | 13 | 8.61 |
| Jacket | low_engagement | 77 | 47.24 |
| Jacket | champions | 50 | 30.67 |
| Jacket | at_risk_premiums | 20 | 12.27 |
| Jacket | growth_loyalists | 16 | 9.82 |
| Jeans | low_engagement | 66 | 53.23 |
| Jeans | champions | 33 | 26.61 |
| Jeans | at_risk_premiums | 19 | 15.32 |
| Jeans | growth_loyalists | 6 | 4.84 |
| Jewelry | champions | 75 | 43.86 |
| Jewelry | low_engagement | 52 | 30.41 |
| Jewelry | at_risk_premiums | 24 | 14.04 |
| Jewelry | growth_loyalists | 20 | 11.7 |
| Pants | low_engagement | 78 | 45.61 |
| Pants | champions | 66 | 38.6 |
| Pants | growth_loyalists | 14 | 8.19 |
| Pants | at_risk_premiums | 13 | 7.6 |
| Sandals | low_engagement | 66 | 41.25 |
| Sandals | champions | 53 | 33.13 |
| Sandals | at_risk_premiums | 23 | 14.38 |
| Sandals | growth_loyalists | 18 | 11.25 |
| Scarf | champions | 63 | 40.13 |
| Scarf | low_engagement | 58 | 36.94 |
| Scarf | at_risk_premiums | 22 | 14.01 |
| Scarf | growth_loyalists | 14 | 8.92 |
| Shirt | champions | 67 | 39.64 |
| Shirt | low_engagement | 65 | 38.46 |
| Shirt | at_risk_premiums | 21 | 12.43 |
| Shirt | growth_loyalists | 16 | 9.47 |
| Shoes | low_engagement | 64 | 42.67 |
| Shoes | champions | 56 | 37.33 |
| Shoes | at_risk_premiums | 19 | 12.67 |
| Shoes | growth_loyalists | 11 | 7.33 |
| Shorts | champions | 59 | 37.58 |
| Shorts | low_engagement | 59 | 37.58 |
| Shorts | at_risk_premiums | 20 | 12.74 |
| Shorts | growth_loyalists | 19 | 12.1 |
| Skirt | champions | 63 | 39.87 |
| Skirt | low_engagement | 60 | 37.97 |
| Skirt | at_risk_premiums | 23 | 14.56 |
| Skirt | growth_loyalists | 12 | 7.59 |
| Sneakers | champions | 60 | 41.38 |
| Sneakers | low_engagement | 59 | 40.69 |
| Sneakers | at_risk_premiums | 14 | 9.66 |
| Sneakers | growth_loyalists | 12 | 8.28 |
| Socks | low_engagement | 63 | 39.62 |
| Socks | champions | 60 | 37.74 |
| Socks | at_risk_premiums | 19 | 11.95 |
| Socks | growth_loyalists | 17 | 10.69 |
| Sunglasses | champions | 62 | 38.51 |
| Sunglasses | low_engagement | 55 | 34.16 |
| Sunglasses | growth_loyalists | 26 | 16.15 |
| Sunglasses | at_risk_premiums | 18 | 11.18 |
| Sweater | champions | 67 | 40.85 |
| Sweater | low_engagement | 61 | 37.2 |
| Sweater | at_risk_premiums | 19 | 11.59 |
| Sweater | growth_loyalists | 17 | 10.37 |
| T-shirt | low_engagement | 56 | 38.1 |
| T-shirt | champions | 53 | 36.05 |
| T-shirt | at_risk_premiums | 25 | 17.01 |
| T-shirt | growth_loyalists | 13 | 8.84 |

### Query 4
Rows: 25

| item_purchased | avg_previous_purchases |
| --- | --- |
| Jewelry | 28.91 |
| Coat | 26.81 |
| Scarf | 26.78 |
| Blouse | 26.68 |
| Dress | 26.55 |
| Gloves | 26.44 |
| Boots | 26.36 |
| Shorts | 26.04 |
| Shirt | 25.67 |
| Sweater | 25.6 |
| Sunglasses | 25.6 |
| Hat | 25.33 |
| Shoes | 25.27 |
| Sneakers | 25.23 |
| Pants | 25.16 |
| Socks | 24.94 |
| Skirt | 24.84 |
| T-shirt | 24.82 |
| Handbag | 24.71 |
| Hoodie | 24.32 |
| Sandals | 24.18 |
| Belt | 24.08 |
| Backpack | 23.57 |
| Jacket | 23.12 |
| Jeans | 21.48 |

### Query 5
Rows: 25

| item_purchased | champions_pct |
| --- | --- |
| Boots | 46.53 |
| Jewelry | 43.86 |
| Sneakers | 41.38 |
| Handbag | 41.18 |
| Sweater | 40.85 |
| Scarf | 40.13 |
| Skirt | 39.87 |
| Coat | 39.75 |
| Shirt | 39.64 |
| Gloves | 39.29 |
| Dress | 39.16 |
| Pants | 38.6 |
| Sunglasses | 38.51 |
| Socks | 37.74 |
| Shorts | 37.58 |
| Shoes | 37.33 |
| Hoodie | 37.09 |
| Hat | 36.36 |
| Blouse | 36.26 |
| T-shirt | 36.05 |
| Backpack | 33.57 |
| Sandals | 33.13 |
| Jacket | 30.67 |
| Belt | 28.57 |
| Jeans | 26.61 |

### Query 6
Rows: 25

| item_purchased | low_engagement_pct |
| --- | --- |
| Jeans | 53.23 |
| Jacket | 47.24 |
| Handbag | 46.41 |
| Pants | 45.61 |
| Hoodie | 44.37 |
| Belt | 42.86 |
| Shoes | 42.67 |
| Backpack | 42.66 |
| Dress | 42.17 |
| Sandals | 41.25 |
| Sneakers | 40.69 |
| Coat | 40.37 |
| Socks | 39.62 |
| Hat | 39.61 |
| Shirt | 38.46 |
| T-shirt | 38.1 |
| Skirt | 37.97 |
| Shorts | 37.58 |
| Blouse | 37.43 |
| Sweater | 37.2 |
| Scarf | 36.94 |
| Gloves | 35.71 |
| Sunglasses | 34.16 |
| Boots | 34.03 |
| Jewelry | 30.41 |


## queries/05_customer_profile.sql
### Query 1
Rows: 1

| customer_count | avg_value_score | avg_loyalty_score | avg_previous_purchases | avg_review_rating |
| --- | --- | --- | --- | --- |
| 1469 | 63.46 | 73.12 | 37.22 | 3.81 |

### Query 2
Rows: 6

| age_group | customer_count | customer_percentage |
| --- | --- | --- |
| 46-55 | 298 | 20.29 |
| 56-65 | 291 | 19.81 |
| 26-35 | 279 | 18.99 |
| 36-45 | 264 | 17.97 |
| 18-25 | 202 | 13.75 |
| 65+ | 135 | 9.19 |

### Query 3
Rows: 2

| gender | customer_count | customer_percentage |
| --- | --- | --- |
| Male | 925 | 62.97 |
| Female | 544 | 37.03 |

### Query 4
Rows: 50

| location | customer_count | customer_percentage |
| --- | --- | --- |
| Alabama | 43 | 2.93 |
| Nevada | 38 | 2.59 |
| Minnesota | 38 | 2.59 |
| Illinois | 38 | 2.59 |
| Pennsylvania | 37 | 2.52 |
| Hawaii | 36 | 2.45 |
| Arkansas | 36 | 2.45 |
| Wyoming | 35 | 2.38 |
| Iowa | 35 | 2.38 |
| Montana | 33 | 2.25 |
| Missouri | 33 | 2.25 |
| California | 33 | 2.25 |
| Alaska | 33 | 2.25 |
| Tennessee | 32 | 2.18 |
| North Carolina | 32 | 2.18 |
| New York | 32 | 2.18 |
| Mississippi | 32 | 2.18 |
| Maryland | 32 | 2.18 |
| Oregon | 31 | 2.11 |
| Michigan | 31 | 2.11 |
| Georgia | 31 | 2.11 |
| New Mexico | 30 | 2.04 |
| Nebraska | 30 | 2.04 |
| Louisiana | 30 | 2.04 |
| Indiana | 30 | 2.04 |
| Arizona | 30 | 2.04 |
| Ohio | 29 | 1.97 |
| Idaho | 29 | 1.97 |
| Connecticut | 29 | 1.97 |
| Vermont | 28 | 1.91 |
| Kentucky | 28 | 1.91 |
| Delaware | 28 | 1.91 |
| Utah | 27 | 1.84 |
| Maine | 27 | 1.84 |
| Colorado | 27 | 1.84 |
| Washington | 26 | 1.77 |
| Virginia | 26 | 1.77 |
| Texas | 26 | 1.77 |
| West Virginia | 25 | 1.7 |
| North Dakota | 25 | 1.7 |
| New Hampshire | 25 | 1.7 |
| Massachusetts | 25 | 1.7 |
| South Dakota | 23 | 1.57 |
| South Carolina | 22 | 1.5 |
| New Jersey | 22 | 1.5 |
| Florida | 22 | 1.5 |
| Wisconsin | 21 | 1.43 |
| Oklahoma | 20 | 1.36 |
| Rhode Island | 19 | 1.29 |
| Kansas | 19 | 1.29 |

### Query 5
Rows: 25

| item_purchased | customer_count | customer_percentage |
| --- | --- | --- |
| Jewelry | 75 | 5.11 |
| Sweater | 67 | 4.56 |
| Shirt | 67 | 4.56 |
| Boots | 67 | 4.56 |
| Pants | 66 | 4.49 |
| Dress | 65 | 4.42 |
| Coat | 64 | 4.36 |
| Skirt | 63 | 4.29 |
| Scarf | 63 | 4.29 |
| Handbag | 63 | 4.29 |
| Sunglasses | 62 | 4.22 |
| Blouse | 62 | 4.22 |
| Socks | 60 | 4.08 |
| Sneakers | 60 | 4.08 |
| Shorts | 59 | 4.02 |
| Shoes | 56 | 3.81 |
| Hoodie | 56 | 3.81 |
| Hat | 56 | 3.81 |
| Gloves | 55 | 3.74 |
| T-shirt | 53 | 3.61 |
| Sandals | 53 | 3.61 |
| Jacket | 50 | 3.4 |
| Backpack | 48 | 3.27 |
| Belt | 46 | 3.13 |
| Jeans | 33 | 2.25 |

### Query 6
Rows: 6

| payment_method | customer_count | customer_percentage |
| --- | --- | --- |
| PayPal | 259 | 17.63 |
| Credit Card | 259 | 17.63 |
| Cash | 259 | 17.63 |
| Debit Card | 239 | 16.27 |
| Venmo | 232 | 15.79 |
| Bank Transfer | 221 | 15.04 |

### Query 7
Rows: 6

| shipping_type | customer_count | customer_percentage |
| --- | --- | --- |
| Standard | 254 | 17.29 |
| Free Shipping | 247 | 16.81 |
| Store Pickup | 246 | 16.75 |
| Express | 246 | 16.75 |
| 2-Day Shipping | 245 | 16.68 |
| Next Day Air | 231 | 15.72 |

### Query 8
Rows: 2

| customer_type | customer_count | avg_value_score | avg_loyalty_score | avg_previous_purchases | avg_review_rating |
| --- | --- | --- | --- | --- | --- |
| champions | 1469 | 63.46 | 73.12 | 37.22 | 3.81 |
| low_engagement | 1566 | 36.56 | 31.41 | 14.25 | 3.7 |

### Query 9
Rows: 12

| age_group | gender | customer_count | avg_value_score | avg_loyalty_score | avg_previous_purchases |
| --- | --- | --- | --- | --- | --- |
| 46-55 | Male | 192 | 64.67 | 71.98 | 37.24 |
| 36-45 | Male | 161 | 63.98 | 73.66 | 38.1 |
| 26-35 | Female | 114 | 63.92 | 74.26 | 35.96 |
| 56-65 | Female | 106 | 63.73 | 76.5 | 36.13 |
| 65+ | Male | 91 | 63.69 | 72.1 | 38.24 |
| 18-25 | Male | 131 | 63.6 | 70.75 | 37.08 |
| 18-25 | Female | 71 | 63.56 | 73.98 | 35.92 |
| 65+ | Female | 44 | 63.39 | 73.86 | 37.02 |
| 36-45 | Female | 103 | 62.94 | 74.18 | 36.55 |
| 26-35 | Male | 165 | 62.88 | 71.75 | 37.44 |
| 56-65 | Male | 185 | 62.69 | 72.47 | 38.57 |
| 46-55 | Female | 106 | 62.03 | 74.94 | 36.52 |

### Query 10
Rows: 4

| customer_type | customer_count | avg_value_score | avg_loyalty_score | avg_previous_purchases | avg_review_rating |
| --- | --- | --- | --- | --- | --- |
| champions | 1469 | 63.46 | 73.12 | 37.22 | 3.81 |
| at_risk_premiums | 478 | 55.91 | 42.37 | 20.37 | 3.89 |
| growth_loyalists | 387 | 44.49 | 63.39 | 31.38 | 3.56 |
| low_engagement | 1566 | 36.56 | 31.41 | 14.25 | 3.7 |

