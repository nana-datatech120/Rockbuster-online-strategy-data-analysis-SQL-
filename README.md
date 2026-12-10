# Rockbuster Stealth Online Video Rental Strategy Analysis (2020)

## 1. Project Background & Business Objectives
Facing intense competition from streaming platforms such as Netflix and Amazon Prime, **Rockbuster Stealth LLC**—a former brick-and-mortar movie rental company—plans to leverage its existing film licenses to launch an online video rental service.

Working from a Business Intelligence (BI) perspective, this project loads Rockbuster's relational dataset (film inventory, customers, payments, and locations) into **PostgreSQL** and uses **SQL** to answer key strategic questions for the 2020 launch:
1. Which film ratings contribute the highest and lowest share of revenue?
2. What are the minimum, average, and maximum rental durations across films?
3. Which countries have the largest customer base and highest revenue, and where are top high-LTV customers located?
4. How should Rockbuster prioritize content and regional marketing for its online rollout?

---

## 2. Tech Stack & SQL Capabilities
* **Database & Querying:** PostgreSQL, SQL (`SELECT`, `WHERE`, `GROUP BY`, `HAVING`, `CASE`, `INNER/LEFT JOIN`, Subqueries, Common Table Expressions / CTEs)
* **Data Modeling & Documentation:** Relational database schema exploration, Data Dictionary, data cleaning & summary profiling
* **Reporting & Presentation:** Microsoft Excel, Microsoft PowerPoint

---

## 3. Key Findings & Insights
* **Revenue by Film Rating:** **PG-13 (22.6%)** and **NC-17 (20.6%)** generate the largest revenue share (over 43% combined), followed by **PG (20.0%)** and **R (19.7%)**, while **G-rated** titles account for the lowest share (**17.1%**).
* **Rental Duration:** Film rental durations range from **3 to 7 days**, with an average of **5 days**.
* **Geographic & High-LTV Customer Distribution:** **India** and **China** lead in both customer volume and total revenue, supported by strong markets such as the **U.S., Japan, Mexico, and Brazil**. Top 5 high-LTV customers are located across **India, China, Japan, Mexico, and the U.S.**, while markets such as the **Philippines, Indonesia, Nigeria, and Argentina** show smaller customer counts with meaningful revenue contributions.

---

## 4. Strategic Recommendations for 2020 Launch
1. **Prioritize High-Performing Content:** Focus catalog promotion and licensing/production priorities on **PG-13** and **NC-17** titles while reassessing lower-performing **G-rated** offerings.
2. **Double Down on Core Markets:** Concentrate primary launch marketing and customer retention efforts in high-revenue, high-volume markets (**India, China, U.S., Japan, and Mexico**).
3. **Run Targeted Promotions in Emerging Markets:** Introduce localized pricing or promotional offers in growth markets (**Philippines, Indonesia, Nigeria, and Argentina**) to expand customer acquisition.

---

## 5. Repository Structure
```text
├── data/          # SQL query output workbook (.xlsx) & data dictionary (.pdf)
├── sql/           # Selected SQL query exercises & documentation (.pdf)
├── reports/       # Final executive presentation deck (.pptx)
└── README.md      # Project overview, methodology, and findings
