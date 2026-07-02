# Movie & Streaming Platform Viewership Analysis

SQL + Power BI project analysing viewership patterns on a fictional streaming platform. Covers content performance by genre, monthly watch trends, user engagement, and completion rates across 30 titles and 50 viewing sessions.

---

## Tools

SQL (MySQL) · Power BI

---

## Project Structure

| File | Description |
|---|---|
| `streaming_analysis.sql` | Database setup, all analysis queries, and a flat view for Power BI |
| `streaming_dashboard_data.csv` | Flat export of the SQL view — used as Power BI data source |
| `powerbi_setup_guide.txt` | Step-by-step guide to recreate the dashboard in Power BI Desktop |
| `dashboard_preview.png` | Screenshot of the final Power BI dashboard |

---

## Database Structure

| Table | Rows | Description |
|---|---|---|
| content | 30 | Titles with genre, type, release year, rating, duration |
| viewing_logs | 50 | User watch sessions with date, minutes watched, and completion flag |

---

## What the SQL Covers

**Exploration** — Content sorted by rating, sessions where viewers dropped before finishing, titles released in 2023.

**Joins** — Combined content and viewing logs to get full session details including title, genre, watch time, and completion status.

**Aggregations** — Total watch hours and completion rate by genre, most watched titles, monthly viewership trend, most active users by total watch time.

**Subqueries** — Genre with highest average rating, titles rated above platform average, users with above-average session counts.

**Window Functions** — Ranked titles by views within each genre using RANK() OVER PARTITION BY. Running total of watch hours across months.

**View** — Created `vw_streaming_dashboard` as a flat denormalized view combining all key fields — this is what gets imported into Power BI.

---

## Power BI Dashboard

Built on top of the SQL view export. Includes:

- KPI cards — Total Watch Hours, Total Views, Avg Rating, Completion Rate, Total Titles
- Watch hours by genre (bar chart)
- Monthly viewership trend (line chart)
- Top 10 most watched titles (bar chart)
- Completion vs Dropped breakdown (donut chart)
- Full content table with ratings and view counts
- Slicers for Genre, Content Type, and Release Year

---

## Key Findings

- Sci-Fi and Drama lead in total watch hours across the platform
- The Silent Grid and The Red Curtain are the top-rated titles with ratings above 8.9
- Viewership grew consistently from January through May 2024
- Overall completion rate is above 90% — viewers are finishing what they start
- 3 out of 50 sessions were dropped, all within the first half of the content

---

## How to Run

1. Run `streaming_analysis.sql` in MySQL Workbench to set up the database and explore queries
2. Import `streaming_dashboard_data.csv` into Power BI Desktop
3. Follow `powerbi_setup_guide.txt` to build the dashboard step by step
