### Q1. Overall tender health: total, awarded, cancelled, cancellation rate

| total_tenders | awarded | cancelled | cancellation_rate_pct |
|---|---|---|---|
| 300 | 277 | 23 | 7.7 |

### Q2. Demand by category: tender count and total estimated value (INR lakh)

| category_name | tenders | est_value_lakh |
|---|---|---|
| Civil Works | 33 | 1307.3 |
| Medical Consumables | 38 | 1265.7 |
| IT Hardware | 40 | 1233.1 |
| Vehicle Hiring | 36 | 1030.2 |
| Electrical Equipment | 37 | 967.1 |
| Office Furniture | 39 | 919.3 |
| Stationery | 45 | 783.5 |
| Housekeeping Services | 32 | 742.8 |

### Q3. Average bids per tender by category (vendor participation / competition)

| category_name | avg_bids_per_tender |
|---|---|
| Housekeeping Services | 3.94 |
| Electrical Equipment | 3.76 |
| IT Hardware | 3.58 |
| Civil Works | 3.58 |
| Medical Consumables | 3.53 |
| Stationery | 3.47 |
| Vehicle Hiring | 3.22 |
| Office Furniture | 2.79 |

### Q4. Tenders that received zero bids (data-quality / risk flag)

| tender_id | category_name | department | estimated_value |
|---|---|---|---|
| 268 | Vehicle Hiring | Transport | 4846000.0 |
| 249 | Office Furniture | Water Board | 4339000.0 |
| 194 | Office Furniture | Water Board | 4023000.0 |
| 136 | IT Hardware | Education | 3238000.0 |
| 187 | Civil Works | Health | 3069000.0 |
| 52 | Office Furniture | Municipal Corp | 2702000.0 |
| 166 | Office Furniture | Municipal Corp | 2670000.0 |
| 94 | Office Furniture | Police | 1874000.0 |
| 108 | Stationery | Public Works | 1815000.0 |
| 119 | Stationery | Health | 1185000.0 |

### Q5. Savings achieved: winning price vs estimated value, by category

| category_name | savings_pct |
|---|---|
| Office Furniture | 13.05 |
| Electrical Equipment | 12.72 |
| IT Hardware | 12.55 |
| Housekeeping Services | 11.63 |
| Civil Works | 10.95 |
| Medical Consumables | 10.55 |
| Stationery | 10.42 |
| Vehicle Hiring | 9.62 |

### Q6. Top 5 vendors by wins, with win rate (CTE)

| vendor_name | city | bids_placed | wins | win_rate_pct |
|---|---|---|---|---|
| Vendor FC Enterprises | Varanasi | 39 | 14 | 35.9 |
| Vendor EE Enterprises | Prayagraj | 26 | 13 | 50.0 |
| Vendor DB Enterprises | Noida | 35 | 13 | 37.1 |
| Vendor DC Enterprises | Agra | 49 | 13 | 26.5 |
| Vendor DA Enterprises | Gorakhpur | 34 | 12 | 35.3 |

### Q7. MSME vs non-MSME participation and win share

| vendor_type | bids | wins | win_rate_pct |
|---|---|---|---|
| MSME | 601 | 162 | 27.0 |
| Non-MSME | 440 | 115 | 26.1 |

### Q8. Monthly tender volume with month-over-month change (window function)

| month | tenders | prev_month | change |
|---|---|---|---|
| 2024-01 | 11 |  |  |
| 2024-02 | 16 | 11 | 5 |
| 2024-03 | 10 | 16 | -6 |
| 2024-04 | 12 | 10 | 2 |
| 2024-05 | 15 | 12 | 3 |
| 2024-06 | 10 | 15 | -5 |
| 2024-07 | 17 | 10 | 7 |
| 2024-08 | 15 | 17 | -2 |
| 2024-09 | 9 | 15 | -6 |
| 2024-10 | 13 | 9 | 4 |
| 2024-11 | 17 | 13 | 4 |
| 2024-12 | 14 | 17 | -3 |

### Q9. Seasonality: tenders published per calendar quarter

| year | quarter | tenders |
|---|---|---|
| 2024 | Q1 | 37 |
| 2024 | Q2 | 37 |
| 2024 | Q3 | 41 |
| 2024 | Q4 | 44 |
| 2025 | Q1 | 41 |
| 2025 | Q2 | 39 |
| 2025 | Q3 | 33 |
| 2025 | Q4 | 28 |

### Q10. Rank vendors within each category by wins (RANK window function), keep top 1

| category_name | vendor_name | wins |
|---|---|---|
| Civil Works | Vendor AB Enterprises | 3 |
| Civil Works | Vendor FD Enterprises | 3 |
| Electrical Equipment | Vendor EE Enterprises | 4 |
| Housekeeping Services | Vendor FC Enterprises | 6 |
| IT Hardware | Vendor BA Enterprises | 3 |
| IT Hardware | Vendor BB Enterprises | 3 |
| IT Hardware | Vendor CD Enterprises | 3 |
| IT Hardware | Vendor DB Enterprises | 3 |
| IT Hardware | Vendor EA Enterprises | 3 |
| IT Hardware | Vendor FB Enterprises | 3 |
| IT Hardware | Vendor FD Enterprises | 3 |
| Medical Consumables | Vendor EE Enterprises | 5 |
| Office Furniture | Vendor DC Enterprises | 4 |
| Stationery | Vendor CD Enterprises | 4 |
| Stationery | Vendor DA Enterprises | 4 |
| Vehicle Hiring | Vendor AE Enterprises | 3 |
| Vehicle Hiring | Vendor BA Enterprises | 3 |
| Vehicle Hiring | Vendor CA Enterprises | 3 |
| Vehicle Hiring | Vendor EC Enterprises | 3 |
