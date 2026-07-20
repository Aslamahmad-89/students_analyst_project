# 📊 Student Performance Analytics System

An end-to-end data analytics project analyzing the factors that influence student academic performance — built using **SQL, Excel, Python (Pandas/Seaborn), and Power BI**.

**Created by:** Aslam Ahmad

---

## 🎯 Project Objective

Institutions collect large amounts of student data, but converting it into actionable insight is often difficult. This project analyzes a dataset of 6,607 students to identify which factors — attendance, study hours, parental involvement, family income, and more — have the strongest relationship with exam performance, and presents the findings through an interactive dashboard.

---

## 🔧 Tools & Workflow

```
Data Storage → SQL Analysis → Excel → Python (Pandas) → Visualization → Power BI Dashboard
```

| Tool | Purpose |
|------|---------|
| **Excel** | Initial data check, pivot summary, quick correlation check |
| **MySQL** | Structured storage and business-question queries (GROUP BY, WHERE, aggregation) |
| **Python (Pandas, Seaborn, Matplotlib)** | Data cleaning, correlation analysis, statistical visualization |
| **Power BI** | Final interactive dashboard for presentation |

**Dataset:** [Student Performance Factors Dataset](https://www.kaggle.com/datasets/mosapabdelghany/student-performance-factors-dataset) (Kaggle) — 6,607 records, 20 features covering academic, behavioral, and socioeconomic factors.

---

## 📈 Key Insights

### 1. Attendance — Strongest Predictor
| Attendance | Average Exam Score |
|---|---|
| Below 75% | 64.76 |
| 75% and above | 68.64 |

Correlation with Exam Score: **0.581** (moderate-strong positive relationship)

### 2. Hours Studied — Second Strongest Factor
Correlation with Exam Score: **0.445**

Scatter plot analysis shows a positive trend, though with variance — some students achieved high scores with relatively few study hours, suggesting other factors (like attendance) compensate.

### 3. Parental Involvement — Clear Positive Trend
| Involvement Level | Average Exam Score |
|---|---|
| Low | 66.36 |
| Medium | 67.10 |
| High | 68.09 |

### 4. Family Income — Mild Positive Trend
| Income Level | Average Exam Score |
|---|---|
| Low | 66.85 |
| Medium | 67.34 |
| High | 67.84 |

### 5. School Type & Gender — Negligible Impact
| Factor | Category | Avg Score |
|---|---|---|
| School Type | Public | 67.21 |
| School Type | Private | 67.29 |
| Gender | Male | 67.23 |
| Gender | Female | 67.24 |

Differences under 0.2 points indicate these factors are not meaningful predictors of performance in this dataset.

### 6. Sleep Hours & Physical Activity — No Meaningful Effect
Correlation with Exam Score: -0.017 and 0.028 respectively — both negligible.

### 7. Data Cleaning
Missing values were identified and handled in three columns:
- Teacher_Quality (78 missing)
- Parental_Education_Level (90 missing)
- Distance_from_Home (67 missing)

All were imputed with an "Unknown" category to preserve row completeness for analysis.

### 8. Pass/Fail Comparison (custom 70-point threshold, for visualization only)
Boxplot analysis shows students who scored 70+ had a median attendance of ~90%, compared to ~76% for those who scored below 70 — visually reinforcing attendance as a key differentiator.

---

## 📊 Visualizations

This project includes the following charts (generated via Python):
- **Correlation Heatmap** — shows the strength of relationship between all numeric factors and Exam Score
- **Boxplot** — Attendance distribution across Pass/Fail groups
- **Scatter Plot** — Hours Studied vs Exam Score

*(See `/screenshots` folder for chart images and the Power BI dashboard preview)*

---

## 🖥️ Power BI Dashboard

An interactive dashboard was built featuring:
- KPI cards (Total Students, Average Exam Score)
- Bar charts comparing performance across Parental Involvement, Family Income, and School Type
- Gender slicer for interactive filtering

---

## 📁 Project Structure

```
Student-Performance-Analytics-System/
│
├── SQL/
│   └── queries.sql
├── Excel/
│   └── StudentPerformanceFactors_Analysis.xlsx
├── Python/
│   └── analysis.py
├── PowerBI/
│   └── Student_Performance_Dashboard.pbix
├── screenshots/
│   ├── correlation_heatmap.png
│   ├── attendance_boxplot.png
│   ├── scatter_hours_score.png
│   └── dashboard_preview.png
├── StudentPerformanceFactors.csv
└── README.md
```

---

## ▶️ How to Run

1. Clone this repository
2. Load `StudentPerformanceFactors.csv` into MySQL using the schema and queries in `/SQL/queries.sql`
3. Run `Python/analysis.py` (requires `pandas`, `numpy`, `matplotlib`, `seaborn`) to reproduce the cleaning, correlation analysis, and charts
4. Open `PowerBI/Student_Performance_Dashboard.pbix` in Power BI Desktop to view the interactive dashboard

---

## 📌 Note on Dataset

This project uses a publicly available Kaggle dataset for demonstration purposes. All insights, queries, cleaning steps, and visualizations were independently designed and executed as part of this analysis.
