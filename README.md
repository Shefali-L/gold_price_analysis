# Gold Price Analysis (2004–2026)

An exploratory data analysis (EDA) project examining 22 years of daily gold price movements, market volatility, volume trends, and macroeconomic drivers to uncover historical patterns and actionable investment insights.

---

## 📌 Table of Contents
- [Project Overview](#-project-overview)
- [Dataset Summary](#-dataset-summary)
- [Project Structure](#-project-structure)
- [Key Market Trends & Insights](#-key-market-trends--insights)
- [Power BI Report](#-power-bi-dashboard)
- [How to Run This Project](#-how-to-run-this-project)
- [Recommendations](#-recommendations)
- [Author & Contact](#-author--contact)

---

## 📌 Project Overview

Gold is traditionally viewed as a safe-haven asset during times of economic uncertainty. This project analyzes daily gold market data spanning from **2004 to 2026** (5,531 daily records) to evaluate price trends across different market eras, volatility spikes during crisis periods, and volume-price correlations.

### Key Objectives
- Clean and structure historical daily financial data.
- Perform SQL-based analytical queries to track Y-O-Y growth, monthly averages, and volatility ranges.
- Visualize historical trends and volatility patterns using Power BI.
- Provide strategic takeaways for investors, businesses, and financial analysts.

---

## 📊 Dataset Summary

- **Timeframe:** 2004 – 2026 (22 years)
- **Total Records:** 5,531 daily entries
- **Variables Analyzed:** `Date`, `Open`, `High`, `Low`, `Close`, `Volume`

---

## 🛠️ Tools Used

1. **Python (Pandas):** Data loading, handling null values, and standardizing column naming (`snake_case`).
2. **PostgreSQL:** Executing relational SQL queries for gap detection, annual high/low calculations, and monthly aggregate trends.
3. **Power BI:** Interactive dashboards for visualizing market performance and trendlines.

---

## 📂 Project Structure
```text
├── gold_price_analysis.pdf                       # Detailed project report
├── gold_price_analysis.ipynb                     # Python EDA & Analysis Notebook
├── gold_price_analysis.csv                       # Dataset file
├── gold_price_analysis.pbix                      # Power BI Interactive Dashboard
├── gold_price_analysis.sql                       # SQL Queries & Data Analysis
└── README.md                                     # Project Documentation

```
---

## 📈 Key Market Trends & Insights

### 1. Historical Price Eras
* **2004–2008:** Stable growth phase, rising from **$380** to **$900**.
* **2009–2012:** Post-financial crisis surge pushing prices past **$1,800**.
* **2013–2018:** Market correction and consolidation between **$1,200** and **$1,400**.
* **2019–2021:** Pandemic-driven rally crossing **$2,000**.
* **2022–2026:** Period of mixed volatility influenced by geopolitical and macroeconomic factors.

### 2. Volatility Analysis
* **Turbulent Years (e.g., 2008 Recession & 2020 Pandemic):** Average daily swing of **$20 – $30**.
* **Stable Periods:** Average daily swing of **$5 – $10**.

### 3. Volume & Growth Highlights
* **Peak Year-Over-Year (Y-O-Y) Growth:** **+30.75%** in **2007**.
* **Volume Dynamics:** Volume spikes strongly correlate with rapid price surges, signaling high speculative market activity.

---

## 📊 Power BI Dashboard
The included .pbix file provides an interactive visual dashboard featuring:
* It shows fluctuations in gold prices.
* It shows Year Over Year growth rate.
* Volatility Analysis.
  
![Power BI Dashboard Preview](power_bi_image1.png)

---

![Power BI Dashboard Preview](power_bi_image2.png)

---

## 🚀 How to Run This Project
### 1. Python Analysis (Jupyter Notebook)
* Open Command Prompt or PowerShell and clone the repository:
```DOS
git clone https://github.com/Shefali-L/gold_price_analysis.git
```

* Install the required Python packages:
```DOS
pip install pandas numpy matplotlib seaborn jupyter
```

* Launch Jupyter Notebook:
```DOS
jupyter notebook gold_price_analysis.ipynb
```


### 2. SQL Analysis
* Import gold_price_analysis.csv into your preferred SQL database management system (e.g., PostgreSQL, MySQL, SQL Server).
* Execute the queries in gold_price_analysis.sql to reproduce data aggregations and segmentations.

### 3. Power BI Dashboard
* Download and install Power BI Desktop.
* Open gold_price_analysis.pbix to interact with the visualizations.


---


## 💡 Recommendations

* **For Investors:** Utilize gold for portfolio diversification, particularly during high-risk macroeconomic periods.
* **For Businesses:** Monitor gold price shifts to hedge raw material costs in dependent industries.
* **For Quantitative Analysts:** Apply time-series forecasting models (such as **ARIMA** or **Prophet**) to model future price dynamics.

---

## 👤 Author & Contact
Author: Shefali L

GitHub: @Shefali-L



