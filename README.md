# Revenue Drop Diagnostic – Product Analytics Case Study

A full **end-to-end product analytics investigation** using **SQL (PostgreSQL)** for diagnostic analysis and **Power BI** for executive-level visualization and reporting.

The goal of this project is to investigate:

- revenue decline drivers
- conversion performance
- funnel behavior
- segment-level impact

using a simulated e-commerce dataset.

This project is designed as a **professional portfolio case** focused on structured KPI decomposition, business thinking, and clear executive storytelling.

---

## Business Context

The **Head of Growth** identified a revenue decline in February compared to January, despite no pricing changes.

The objective was to:

- identify the root cause of the revenue drop
- quantify the impact
- present findings in a clear executive format
- provide a measurable recommended action

Available datasets:

- `users.csv`
- `sessions.csv`
- `orders.csv`
- `events.csv`

---

## Analytical Framework

Revenue was decomposed using a structured business model:

> **Revenue = Traffic × Conversion × AOV**

The investigation followed a systematic diagnostic approach:

1. **KPI validation**
2. **Revenue decomposition**
3. **Funnel analysis**
4. **Segment analysis**
5. **Executive recommendation**

This ensured analysis moved from high-level impact to root cause identification.

---

## Key Findings

- Revenue declined by **14.5%** in February vs January
- Orders decreased by **16%**
- Conversion rate dropped from **32.5% → 28.3%**
- Average Order Value (**AOV**) remained stable
- Traffic declined only slightly (~4% active users)

**Primary issue identified:**

> **Checkout-to-order conversion declined significantly**

Revenue drop was driven by lower purchase completion — not by pricing or AOV changes.

---

## Funnel Analysis

The decline occurred specifically at the final purchase stage:

**Checkout Start → Order Completion**

Upper funnel stages (view product, add to cart, checkout start) showed only minor declines.

However:

- Order completion dropped disproportionately
- Checkout-to-order conversion weakened across segments

This indicates a **purchase completion problem**, not a demand or traffic acquisition issue.

---

## Segment Insights

Checkout-to-order conversion decline was observed:

- Across all devices (**desktop & mobile**)
- Across all countries
- Strongest decline in **Organic** and **Email** traffic

This suggests:

- No device-specific technical bug
- No country-specific payment failure
- Potential change in traffic quality or checkout friction

---

## Root Cause

Revenue decline was primarily driven by:

> **Reduced checkout-to-order conversion**

Not by:

- Pricing changes
- AOV decline
- Major traffic volume drop

The issue is located at the **final purchase completion stage**.

---

## Recommended Action

Initiate an audit of the **checkout-to-order completion process**, with focused analysis on Organic and Email segments.

**Proposed actions:**

- Review recent checkout-related changes
- Analyze payment failure rates
- Evaluate final-step abandonment
- Launch a short-term A/B test

**Target:**

> Restore conversion from **28% back toward January’s 32% level**

**Estimated impact:**

- +90 additional paying users per month
- +$9–10K potential revenue recovery

---

## Tools Used

- **PostgreSQL**
- **SQL** (CTEs, aggregation, funnel logic)
- **Power BI**
- **DAX measures**
- **Revenue decomposition framework**

---

## Repository Structure

# Revenue Drop Diagnostic – Product Analytics Case Study

A full **end-to-end product analytics investigation** using **SQL (PostgreSQL)** for diagnostic analysis and **Power BI** for executive-level visualization and reporting.

The goal of this project is to investigate:

- revenue decline drivers
- conversion performance
- funnel behavior
- segment-level impact

using a simulated e-commerce dataset.

This project is designed as a **professional portfolio case** focused on structured KPI decomposition, business thinking, and clear executive storytelling.

---

## Business Context

The **Head of Growth** identified a revenue decline in February compared to January, despite no pricing changes.

The objective was to:

- identify the root cause of the revenue drop
- quantify the impact
- present findings in a clear executive format
- provide a measurable recommended action

Available datasets:

- `users.csv`
- `sessions.csv`
- `orders.csv`
- `events.csv`

---

## Analytical Framework

Revenue was decomposed using a structured business model:

> **Revenue = Traffic × Conversion × AOV**

The investigation followed a systematic diagnostic approach:

1. **KPI validation**
2. **Revenue decomposition**
3. **Funnel analysis**
4. **Segment analysis**
5. **Executive recommendation**

This ensured analysis moved from high-level impact to root cause identification.

---

## Key Findings

- Revenue declined by **14.5%** in February vs January
- Orders decreased by **16%**
- Conversion rate dropped from **32.5% → 28.3%**
- Average Order Value (**AOV**) remained stable
- Traffic declined only slightly (~4% active users)

**Primary issue identified:**

> **Checkout-to-order conversion declined significantly**

Revenue drop was driven by lower purchase completion — not by pricing or AOV changes.

---

## Funnel Analysis

The decline occurred specifically at the final purchase stage:

**Checkout Start → Order Completion**

Upper funnel stages (view product, add to cart, checkout start) showed only minor declines.

However:

- Order completion dropped disproportionately
- Checkout-to-order conversion weakened across segments

This indicates a **purchase completion problem**, not a demand or traffic acquisition issue.

---

## Segment Insights

Checkout-to-order conversion decline was observed:

- Across all devices (**desktop & mobile**)
- Across all countries
- Strongest decline in **Organic** and **Email** traffic

This suggests:

- No device-specific technical bug
- No country-specific payment failure
- Potential change in traffic quality or checkout friction

---

## Root Cause

Revenue decline was primarily driven by:

> **Reduced checkout-to-order conversion**

Not by:

- Pricing changes
- AOV decline
- Major traffic volume drop

The issue is located at the **final purchase completion stage**.

---

## Recommended Action

Initiate an audit of the **checkout-to-order completion process**, with focused analysis on Organic and Email segments.

**Proposed actions:**

- Review recent checkout-related changes
- Analyze payment failure rates
- Evaluate final-step abandonment
- Launch a short-term A/B test

**Target:**

> Restore conversion from **28% back toward January’s 32% level**

**Estimated impact:**

- +90 additional paying users per month
- +$9–10K potential revenue recovery

---

## Tools Used

- **PostgreSQL**
- **SQL** (CTEs, aggregation, funnel logic)
- **Power BI**
- **DAX measures**
- **Revenue decomposition framework**

---

## Power BI Dashboard

The analysis was translated into a 2-page executive dashboard designed for rapid stakeholder consumption.

### Page 1 – Executive Diagnostic

**Purpose:**  
Provide immediate clarity on what happened and why.

Includes:

- KPI summary (Revenue, Orders, Conversion, AOV)
- Revenue decomposition (Traffic vs Conversion vs AOV)
- Funnel comparison (Checkout → Order)

<img src="screenshots/page1_executive.jpg" width="800"/>

---

### Page 2 – Deep Dive Analysis

**Purpose:**  
Identify which segments drove the conversion decline.

Includes:

- Checkout-to-order conversion by device
- Conversion by acquisition channel
- Conversion by country

<img src="screenshots/page2_deep_dive.jpg" width="800"/>

---

The dashboard was designed with a clear narrative flow:

**Page 1 = What happened**  
**Page 2 = Why it happened**

---

## Repository Structure

Revenue-Drop-Diagnostic/
│
├── data/
├── sql/
├── powerbi/
├── report/
└── README.md

---

## What This Case Demonstrates

- Structured KPI decomposition
- Funnel-based diagnostic thinking
- Segment-driven root cause analysis
- Executive-level communication
- Actionable recommendation design
- Business-oriented storytelling
