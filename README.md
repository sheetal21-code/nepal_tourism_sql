# 🏔️ Nepal Trekking & Tourism Bookings — SQL Data Analysis

An end-to-end MySQL data analysis project exploring booking performance, regional revenue, seasonal demand, guide quality, and dynamic pricing across Nepal's major trekking regions (`Khumbu`, `Annapurna`, `Langtang`, `Manaslu`, and `Mustang`).

## 📁 Repository Structure
- `trekking db.sql` — Complete SQL script containing the `nepal_tourism_db` schema, 20 realistic booking records (`2025–2026`), and 10 business intelligence queries.

## 🛠️ SQL Skills Demonstrated
- **Database & Schema Design:** `CREATE DATABASE`, `CREATE TABLE`, primary keys, decimal & integer data types, and `INSERT INTO` population.
- **Filtering & Sorting:** `WHERE`, `IN`, `BETWEEN`, and multi-column `ORDER BY`.
- **Aggregations & Grouping:** `COUNT()`, `SUM()`, `AVG()`, `ROUND()`, `GROUP BY`, and post-aggregation filtering with `HAVING`.
- **Conditional Logic & Business Rules:** `CASE WHEN` categorization (`Short`, `Classic`, and `Expedition` treks; `Group` vs. `Solo/Duo` bookings), conditional aggregation (`SUM(CASE WHEN ...)`), and 2027 dynamic pricing simulations.

## 📊 Business Questions Answered (10 Queries)
1. **Regional Revenue & Trekker Volume:** Identifies high-revenue trekking regions generating over $5,000 USD.
2. **Route Completion & Cancellation Breakdown:** Tracks completed vs. cancelled/postponed bookings across popular routes.
3. **2026 Completed Trek Revenue:** Calculates booking-level USD revenue for completed 2026 expeditions.
4. **Trek Duration Tiers & Guide Quality:** Segments routes into `Short Trek` (≤7 days), `Classic Trek` (8–13 days), and `Expedition Trek` (14+ days) to evaluate guide ratings.
5. **Top Source Countries in 2026:** Ranks international markets contributing at least 3 trekkers by total USD revenue.
6. **2027 Dynamic Package Pricing:** Simulates 12% and 7% price adjustments for top-rated guides and high-demand Khumbu routes.
7. **Seasonal Demand & Revenue Comparison:** Compares `Autumn` vs. `Spring` trekker volume, group size, and revenue.
8. **Year-over-Year Route Growth (`2025` vs. `2026`):** Compares completed route bookings across consecutive years.
9. **Group Bookings vs. Solo/Duo Treks:** Evaluates average booking revenue between group treks (3+ people) and solo/duo trekkers.
10. **Premium Region Guide & Revenue Audit:** Audits 2026 regions maintaining ≥4.6 average guide ratings and ≥4 trekkers.

## 🚀 How to Run
1. Open **MySQL Workbench** (or any MySQL client).
2. Open `trekking db.sql` and execute the entire script (`Ctrl + Shift + Enter`) to create `nepal_tourism_db`, populate `trekking_bookings`, and view all 10 result grids.
