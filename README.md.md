# PharmaPulse: Sales Performance & Territory Analytics Dashboard

An end-to-end business analytics project analyzing 2 years of pharmaceutical sales data to identify territory performance gaps, seasonal demand patterns, and provide data-driven recommendations — built using **SQL, Excel, and Power BI**.

## Problem Statement

Analyzed 2 years (2024–2025) of pharmaceutical sales data across 15 sales representatives, 12 territories, and 6 drug products (2,160 records) to identify underperforming territories, seasonal demand trends, and provide actionable recommendations for territory optimization and inventory planning.

## Tools Used

- **SQL (MySQL)** — data aggregation, CTEs, window functions (LAG, RANK), STDDEV
- **Microsoft Excel** — pivot tables, formula-driven what-if simulation
- **Power BI** — 4-page interactive dashboard

## Dataset

`pharma_sales_data.csv` — synthetic dataset (2,160 rows) structured to reflect realistic pharma sales patterns: rep-wise and territory-wise monthly sales vs. targets, across 6 drug products in 4 therapeutic categories, Jan 2024–Dec 2025.

> Note: real pharma sales data is proprietary and not publicly available. This dataset was generated with deliberate real-world patterns — seasonal demand spikes, tier-wise territory differences, and declining/growing territory trends — to enable a realistic end-to-end analysis.

## Approach

1. **SQL analysis** (`queries.sql`) — 8 queries covering territory ranking, YoY growth (CTE + LAG), rep-level performance, seasonal drug trends (CTE + RANK), tier-wise comparison, and rep consistency (STDDEV)
2. **Excel** (`pharma_analysis.xlsx`) — pivot-style summaries cross-validated against SQL output, plus a what-if simulation modeling the impact of rep reallocation
3. **Power BI** (`pharma_dashboard.pbix`) — 4-page dashboard: Executive Overview, Rep Performance, Territory Trends, Drug Category Insights
4. **Insights & Recommendations** (`Insights_and_Recommendations.pdf`) — business-facing summary translating the analysis into concrete recommendations

## Key Insights

- **Declining territories:** Bhopal East (-9% YoY) and Patna West (-0.6% YoY) — both Tier-2, achievement rates of 59% and 63%
- **High-growth territory:** Bangalore Central (+14.6% YoY, 103% achievement) — strongest performer
- **Seasonal demand:** Respiratory drugs up to 40% higher in Nov–Feb; Immunology peaks Jun–Aug
- **Rep consistency:** volatility (via STDDEV) flagged separately from simple underperformance
- **Tier-wise gap:** Metro territories consistently outperform Tier-2 territories

## Recommendations

- Reallocate 1 rep from Bhopal East to Bangalore Central to capitalize on high-growth market
- Increase Respiratory drug stock ~30% starting October, ahead of winter demand peak
- Provide targeted coaching for reps with high performance volatility
- Review Tier-2 territory strategy (pricing, rep support, marketing spend)

## Repository Structure

```
├── pharma_sales_data.csv              # Raw dataset
├── queries.sql                        # SQL analysis (8 queries)
├── pharma_analysis.xlsx               # Excel pivot summaries + what-if model
├── pharma_dashboard.pbix              # Power BI dashboard (4 pages)
├── Insights_and_Recommendations.pdf   # Business insights & recommendations
├── screenshots/                       # Dashboard page screenshots
└── README.md
```

## Dashboard Preview

*(Screenshots added in `screenshots/` folder — see Overview, Rep Performance, Territory Trends, and Drug Category pages.)*
