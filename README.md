# Maharashtra Mandi Price Analysis: Onion and Tomato (2024–2025)

## Project overview

This project examines daily mandi price records for onion and tomato across Maharashtra from January 1, 2024, through December 31, 2025. It compares monthly average modal prices, market-level price differences, seasonal highs and lows, and the coverage limitations of the reported data.

Partial-year records from 2026 are excluded from the 2024–2025 comparison and are treated separately as a partial-year update.

## Questions

- How did monthly average modal prices for onion and tomato change from 2024 to 2025?
- Which Maharashtra mandis had the highest and lowest average modal prices for each crop?
- Which markets had the largest price increases and decreases?
- In which months were prices highest and lowest?
- How do reporting frequency, market naming, variety, and grade differences affect comparisons?

## Data coverage and preparation

The dataset contains daily AGMARKNET mandi records for Maharashtra onion and tomato. Major reporting markets include Pune, Mumbai, Nashik, Pen, Panvel, and Dindori. Reporting frequency varies: larger urban and regional markets generally report on 20–28 days per month, while smaller taluka mandis and producer companies report intermittently.

Records with blank or missing values in Market, Commodity, Arrival_Date, or Modal_Price were excluded from the analysis. The preprocessing also filtered zero or negative modal prices, modal prices above ₹30,000 per quintal, inverted minimum/maximum prices, and modal prices substantially outside the reported minimum–maximum range. An extreme December record for Kalvan, reported at ₹45,883,035 per quintal, was identified as a data-entry error.

## Findings

### Overall price trends

- **Onion:** The beginning-of-2024 and end-of-2025 price levels were broadly similar. Monthly averages showed a pronounced rise toward the end of 2024, followed by a peak in November 2024.
- **Tomato:** The end-of-2025 price was 36% above the starting price in 2024. Price peaks were observed in July and August 2024.

### Market comparisons

| Commodity | Highest average modal price | Lowest average modal price |
|---|---:|---:|
| Onion | Shirur — ₹3,312 per quintal | Indapur — ₹700 per quintal |
| Tomato | Panvel APMC — ₹4,777 per quintal | Palus — ₹1,115 per quintal |

Murbad had the largest reported price increase from 2024 to 2025. Malharshree Farmers Producer Co Ltd had the largest reported decrease.

### Seasonal highs and lows

| Commodity | Lowest monthly averages | Highest monthly averages |
|---|---|---|
| Onion | April 2024 — ₹1,227/quintal; May 2025 — ₹1,027/quintal | November 2024 — ₹3,981/quintal; February 2025 — ₹2,141/quintal |
| Tomato | April 2024 — ₹1,066/quintal; March 2025 — ₹859/quintal | July 2024 — ₹3,675/quintal; October 2024 — ₹3,266/quintal; December 2025 — ₹2,710/quintal |

Tomato also recorded an average of ₹2,586 per quintal in August 2025 following a mid-year price surge.

## Data quality and interpretation

- Some physical markets appear under different names across years, such as Ahmednagar and Ahmednagar APMC, Akola and Akola APMC, and Panvel and Panvel APMC. Unmatched single-year labels were excluded from direct year-over-year change rankings to avoid artificial changes.
- Not all mandis report every month or report both crops. For example, Shirur reported onion without a matching tomato series, while Panvel APMC reported tomato without a matching onion series.
- Monthly averages are unweighted across reporting mandis. They reflect the markets active in each month, so changes in reporting-market composition can influence the monthly average.
- A market and arrival date may contain multiple varieties or grades. Averaging them together combines different quality tiers unless the analysis is restricted to a consistent variety or grade.
- Blank or incomplete market records and single-year-only reporting gaps were excluded from year-over-year changes and market rankings.
- These results describe reported wholesale modal prices. They do not explain the causes of price changes or represent consumer retail prices.

## Source

Source links: [Daily Market Prices of Commodity India.](https://www.kaggle.com/datasets/khandelwalmanas/daily-commodity-prices-india)
