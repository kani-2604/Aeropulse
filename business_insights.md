# AeroPulse – Aviation Intelligence Brief

## Project Overview

This document presents the key business insights identified through SQL analysis of Indian aviation data. The findings cover airline performance, airport traffic, domestic routes, state-wise and regional traffic, service categories, and passenger traffic trends.

A total of 16 business insights were identified from the exploratory, comparative, and advanced SQL analyses.



## 1. Airline Performance Insights

### Insight 1: IndiGo leads individual airline passenger traffic

IndiGo recorded approximately **943.74 million passengers**, ranking first among individual airlines. Air India followed with 313.35 million passengers.

**Business implication:** IndiGo has a significantly larger cumulative passenger volume than other individual airlines in the available dataset.

### Insight 2: SpiceJet and Jet Airways recorded similar passenger volumes

SpiceJet recorded approximately **204.04 million passengers**, while Jet Airways recorded approximately **200.23 million passengers**.

**Business implication:** Both airlines contributed substantial passenger volumes to the Indian aviation market during the dataset period.

---

## 2. Domestic Route Insights

### Insight 3: Bengaluru–Delhi is the busiest domestic route in the analysed results

The Bengaluru–Delhi route recorded approximately **45.48 million combined passengers** across both directions.

Other high-traffic routes included:
- Bengaluru–Mumbai: 35.16 million
- Mumbai–Delhi: 32.64 million
- Delhi–Mumbai: 29.56 million
- Delhi–Hyderabad: 29.31 million

**Business implication:** These routes represent major passenger corridors in the analysed domestic route data.

---

## 3. Airport Performance Insights

### Insight 4: Delhi airport leads in overall airport traffic

Delhi airport (DEL) recorded:
- Passenger traffic: **751.49 million**
- Aircraft movements: **5.07 million**
- Freight: **11.90 million**

Mumbai airport (BOM) ranked second across these three measures.

**Business implication:** Delhi is the leading airport among the analysed airports in cumulative passenger, movement, and freight traffic.

### Insight 5: Bengaluru ranks among the top three airports

Bengaluru airport (BLR) recorded approximately **356.48 million passengers**, ranking third after Delhi and Mumbai.

**Business implication:** Bengaluru is another major contributor to India's airport passenger traffic.

---

## 4. State and Regional Insights

### Insight 6: Delhi leads state-level passenger and freight traffic

Delhi recorded approximately:
- Passenger traffic: **1.38 billion**
- Freight: **20.32 million**

Maharashtra ranked second in passenger traffic.

**Business implication:** Delhi represents a major centre of passenger and freight aviation activity in the state-level dataset.

### Insight 7: Maharashtra recorded the highest aircraft movements

Maharashtra recorded approximately **8.51 million aircraft movements**, slightly exceeding Delhi's 8.34 million.

**Business implication:** Maharashtra has substantial airport operational activity in terms of aircraft movements.

### Insight 8: Southern India leads regional passenger traffic

The Southern region recorded approximately **1.16 billion passengers**, followed by:
- Northern region: 1.08 billion
- Western region: 969 million
- Eastern region: 397.51 million
- North Eastern region: 106.97 million

**Business implication:** The Southern region has the highest cumulative passenger traffic among the analysed regions.

---

## 5. Service and Sector Insights

### Insight 9: Scheduled domestic services dominate passenger volume

Scheduled domestic services recorded approximately **3.61 billion passengers**, compared with 670.73 million passengers for scheduled international services.

**Business implication:** Domestic scheduled aviation represents the largest passenger segment in the available operating statistics.

### Insight 10: Scheduled international services have a higher average load factor

The average passenger load factor was:
- Scheduled international: **78.26%**
- Scheduled domestic: **72.41%**

**Business implication:** Scheduled international services recorded a higher average load factor in the analysed data. This is an unweighted average, not a capacity-weighted comparison.

---

## 6. Time-Based Trend Insights

### Insight 11: Passenger traffic generally increased between 2009 and 2019

Annual passenger traffic increased from approximately **108.93 million in 2009** to **336.93 million in 2019**.

**Business implication:** The data shows substantial long-term growth in Indian aviation passenger traffic before 2020.

### Insight 12: Passenger traffic experienced a major decline in 2020

Passenger traffic decreased by approximately **57.64% in 2020** compared with 2019.

Monthly analysis also showed a sharp decline around April 2020.

**Business implication:** The data highlights a major disruption in aviation passenger activity during 2020.

### Insight 13: Passenger traffic recovered after 2020

Annual passenger traffic growth recorded:
- 2021: 28.97%
- 2022: 56.96%
- 2023: 25.33%
- 2024: 7.50%
- 2025: 4.59%

Passenger traffic reached approximately **407.15 million in 2025**.

**Business implication:** The annual data shows a strong recovery after 2020, followed by continued growth at a slower rate in 2024 and 2025.

---

## 7. Advanced SQL Insights

### Insight 14: Airline ranking confirms IndiGo's leading position

The airline ranking analysis placed IndiGo first among individual airlines, followed by Air India, SpiceJet, and Jet Airways.

**Business implication:** Ranking analysis provides a clear comparison of cumulative passenger contributions across airlines.

### Insight 15: Delhi, Mumbai, and Bengaluru are the top three airports

The `DENSE_RANK()` analysis identified:
1. Delhi (DEL)
2. Mumbai (BOM)
3. Bengaluru (BLR)

**Business implication:** These airports are the leading passenger traffic centres in the analysed airport dataset.

### Insight 16: Some airlines recorded high average passenger load factors despite lower passenger volumes

Air Heritage (86.79%), MDLR Airlines (86.53%), and Paramount Airways (85.99%) appeared among the highest average load-factor results.

**Business implication:** Passenger volume and average load factor measure different aspects of airline performance. A smaller airline can record a high average load factor without carrying the largest number of passengers.

---

## Overall Business Observations

The analysis highlights the following broad patterns:

- IndiGo leads individual airline passenger traffic.
- Delhi, Mumbai, and Bengaluru are major airport passenger traffic centres.
- Bengaluru–Delhi is the busiest route in the analysed domestic route results.
- Southern India leads regional passenger traffic.
- Scheduled domestic services account for the largest passenger volume.
- Indian aviation passenger traffic experienced a major decline in 2020, followed by a strong recovery.

## Data Interpretation Notes

1. All cumulative figures represent the available dataset period, not a single financial or calendar year.
2. `all-indian-carriers` is an aggregate category and is excluded from individual airline comparisons.
3. The 2026 annual result is incomplete and should not be compared directly with full-year results.
4. Average passenger load factors are not necessarily weighted by passenger or seat capacity.
5. Domestic route passenger totals combine the two directional counts shown in the query output.
6. Regional and category passenger totals differ, potentially because of differences in source coverage or definitions. They should not be directly reconciled without further investigation.
7. These findings describe observed data patterns and do not independently establish profitability, operational efficiency, or the causes of traffic changes.