# Maven Fuzzy Factory: E-commerce Sales Performance and Customer Behaviour Analysis

![Dashboard overview](https://github.com/Omobolanle-Onayemi/Maven-Fuzzy-Factory-Analysis/blob/main/Maven%20Fuzzy%20Factory%20Dashboard.png)

## Headline Results

From 32,313 orders and 472,871 website sessions (19 March 2012 to 19 March 2015), the analysis found:

- **Revenue grew about 173% from 2013 to 2014**, from $393,248 to $1,075,612.
- **One product, The Original Mr. Fuzzy, brings in 62.47% of all revenue.**
- **Mobile converts far worse than desktop:** 3.09% against 8.50%. Mobile makes 30.84% of sessions but only 14.1% of revenue.
- **gsearch drives 66.8% of sessions and 65.8% of revenue.** bsearch converts slightly better (7.19% against 6.75%).
- **Refunds cost $85,338.69 (4.4% of revenue).** The Birthday Sugar Panda has the highest refund rate (6.04%).
- **November and December 2014 made 25.4% of that year's revenue.**

## 1. Project Overview

Maven Fuzzy Factory is an e-commerce company that wants to understand how its website performs, which products and marketing channels generate sales, and where it loses revenue. This project analyses the company's website traffic, order, product and refund data to answer 10 business questions, builds an interactive Power BI dashboard, and recommends actions for management.

The data is historical and records website activity and sales only. The findings show patterns in the data and do not prove what caused them.

## 2. Data

| File | Description | Rows |
|---|---|---|
| website_sessions.csv | One row per website visit: source, campaign, device | 472,871 |
| orders_mav.csv | One row per order | 32,313 |
| order_items.csv | One row per item bought | 40,025 |
| order_item_refunds.csv | One row per refunded item | 1,731 |
| products.csv | Product list | 4 |
| website_pageviews.csv | One row per page viewed | 1,048,575 |

The raw files were supplied by AnalystLab Africa and are not included in this repository.

**Table relationships**
`website_sessions` → `orders_mav` → `order_items` → `order_item_refunds`, and `products` → `order_items`.

## 3. Tools and Workflow

- **SQL Server and SQL Server Management Studio:** the CSV files were imported into the `Maven_Fuzzy_Factory` database, checked, and used to answer the 10 business questions.
- **Power BI and Power Query:** the tables were loaded into Power BI, cleaned in Power Query, and used to build the dashboard.

## 4. Data Quality and Cleaning

| Issue | Action |
|---|---|
| The text "NULL" in `utm_source`, `utm_campaign`, `utm_content` and `http_referer` (83,328 sessions without UTM values) | `utm_source` relabelled "No UTM Source Recorded"; the other three set to blank |
| `created_at` stored as text in month/day/year order | Converted to dates using the English (United States) locale, so days and months are not swapped |
| Prices stored with ten decimals | Set to two decimals; the values only have two real decimals |
| `website_pageviews` is cut short: it ends on 16 January 2015, while sessions run to 19 March 2015 | Left out of the analysis; none of the questions needs it |
| `products` has no category column | Products compared by `product_name` |

Every ID was checked and is unique. No order, order item or refund is missing its related record. Revenue is the same in `orders_mav` and `order_items` ($1,938,509.75).

Full details are in `docs/Data_Cleaning_Log.pdf`.

## 5. SQL Business Analysis

The 10 questions are answered in `scripts/maven_sql_analysis.sql`.

| # | Question | Result |
|---|---|---|
| 1 | Unique orders | 32,313 |
| 2 | Total revenue | $1,938,509.75 |
| 3 | Top products by revenue | The Original Mr. Fuzzy ($1,211,057.74); only 4 products exist, so 4 rows |
| 4 | Product categories | None in the data; products compared by name |
| 5 | Sessions by marketing source | gsearch 316,035; bsearch 62,823; socialbook 10,685; no UTM source 83,328 |
| 6 | Traffic by device | Desktop 327,027; mobile 145,844 |
| 7 | Session-to-order conversion rate | 6.83% |
| 8 | Refunds | 1,731 refunds worth $85,338.69 |
| 9 | Highest and lowest revenue months | Highest: December 2014 ($144,823.02). Lowest: March 2012 ($2,999.40, a partial month); lowest full month: April 2012 ($4,949.01) |
| 10 | Average order value | $59.99 |

## 6. Power BI Dashboard

The dashboard has six KPI cards (Total Orders, Total Revenue, Total Refunds, Average Order Value, Website Sessions, Conversion Rate) and six charts: Revenue by Month, Top Performing Products, Sales by Product, Sessions by Marketing Channel, Sessions by Device Type and Refund Analysis. Slicers filter the dashboard by product, year, marketing source and device type.

**Note:** sessions and the conversion rate do not change when a product is selected, because sessions are not linked to products. March 2012 and March 2015 are partial months.

## 7. Business Insights and Recommendations

| Insight | Recommendation |
|---|---|
| Revenue grew 173% in 2014 | Find out what drove the growth and plan stock and support for it |
| One product carries 62.47% of revenue | Protect its supply and quality; promote the other products |
| gsearch leads traffic and revenue; bsearch converts slightly better; socialbook converts at 3.21% | Keep gsearch, test more budget on bsearch, review socialbook's spend |
| Mobile converts at 3.09% against 8.50% on desktop | Review the mobile checkout, loading speed and product pages |
| Refund rates range from 1.28% to 6.04% by product | Investigate quality and descriptions for the two highest products |
| November and December 2014 made 25.4% of the year's revenue | Plan campaigns, stock and delivery for the end of the year |

The full discussion is in `docs/Analytical_Report.pdf`.

## 8. Limitations

- The data shows patterns, not causes. It cannot explain why customers request refunds or why mobile converts less.
- Some sessions have no UTM information, so the source of every session cannot be identified.
- The products table has no category field, so category analysis was not possible.
- The data starts on 19 March 2012 and ends on 19 March 2015, so the first and last months are partial.
- The pageviews file is incomplete and was not used.

## 9. Repository Contents

```
├── README.md
├── scripts/
│   └── Maven Fuzzy .sql
├── docs/
│   ├── Analytical Report.pdf
│   └── Data Cleaning Transformation Log.pdf
└── Dashboard screenshots/
```

The Power BI file (`Maven_Fuzzy_Factory_Dashboard.pbix`) and the dashboard video are in the project Google Drive folder: [Google Drive folder](https://drive.google.com/drive/folders/1WdKQfykElC3i1FP9sv1BlIQgoBGnUUwd?usp=sharing)

## 10. Conclusion

This project turned raw e-commerce data into six clear business findings and a working dashboard. It shows a growing business that depends heavily on one product and one marketing channel, and that loses revenue through weak mobile conversion and product refunds. It also shows how SQL Server and Power BI can be used together to move from raw files to recommendations that management can act on.
