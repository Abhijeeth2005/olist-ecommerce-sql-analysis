# Olist E-Commerce — Business Insights and Recommendations

## Executive summary
Analysis of the historical Brazilian Olist marketplace dataset using MySQL identifies opportunities in customer retention, category management and delivery reliability. Merchandise sales refer to item prices on delivered orders, excluding freight; they do not represent Olist's corporate revenue or profit.

| KPI | Result |
|---|---:|
| Merchandise sales | R$13,221,498.11 |
| Delivered orders | 96,478 |
| Unique customers | 93,358 |
| Average order value | R$137.04 |
| Repeat purchase rate | 3.00% |
| Average delivery duration | 12.50 calendar days |
| Late delivery rate | 6.77% |

## 1. Sales performance
- November 2017 recorded the highest observed monthly merchandise sales (R$987,765.37) and 7,289 delivered orders.
- January sales increased from R$111,798.36 in 2017 to R$924,645 in 2018, while average order value declined from R$149.06 to R$130.80. Growth was primarily volume-driven.
- Monthly sales declined approximately 14.2% between May and August 2018.

**Recommendation:** Align capacity and promotional planning with observed demand patterns. Monitor order volume and average order value separately, and investigate the later sales decline before attributing it to a specific cause.

## 2. Customer behaviour
- Only 2,801 of 93,358 customers placed multiple delivered orders (3.00%).
- One-time customers contributed R$12,493,089.36 (94.49%) of merchandise sales; repeat customers contributed R$728,408.75 (5.51%).
- Observed average spending per repeat customer was approximately R$260 versus R$138 for one-time customers.

**Recommendation:** Test post-purchase engagement, personalized recommendations and repeat-purchase incentives. Measure incremental repeat purchases and contribution margin against a control group.

## 3. Product category performance
- Health & Beauty led merchandise sales at R$1,233,131.72 and achieved an average order rating of 4.23/5.
- Watches & Gifts generated R$1,166,176.98 in merchandise sales with an average item price of R$199.04.
- Bed, Bath & Table led unit sales (10,953) but received an average rating of 4.00/5.
- Office Furniture had the lowest average rating (3.64/5) among categories with at least 100 reviewed orders.

**Recommendation:** Prioritize availability in high-demand categories and investigate quality, packaging and fulfillment issues in lower-rated categories. Obtain cost and inventory data before making profitability or stocking decisions.

## 4. Delivery and customer satisfaction
- Of 96,470 delivered orders with valid delivery dates used in the analysis, 6,534 were late and 89,936 were on time.
- Reviewed on-time orders averaged 4.29/5 (89,443 orders), compared with 2.27/5 for reviewed late orders (6,381 orders).
- Alagoas recorded a 21.41% late delivery rate (85 late orders).
- Sao Paulo and Rio de Janeiro recorded 1,820 and 1,495 late orders respectively, together accounting for approximately 50.73% of late deliveries.
- Audio recorded the highest late delivery rate (11.78%) among categories with at least 100 qualifying orders.
- Office Furniture averaged 20.59 delivery days and an 8.05% late delivery rate.

**Recommendation:** Prioritize high-volume delay hotspots in Sao Paulo and Rio de Janeiro while investigating high-rate states such as Alagoas. Review seller dispatch and carrier performance, and test proactive delay notifications.

## 5. Proposed action plan
| Priority | Action | Success metric |
|---|---|---|
| High | Investigate regional delivery bottlenecks | Late delivery rate and late order count |
| High | Test customer retention campaigns | Incremental repeat purchase rate |
| High | Investigate Office Furniture fulfillment and quality | Average rating and delivery duration |
| Medium | Improve availability in high-demand categories | Stockout rate and merchandise sales |
| Medium | Monitor monthly sales trends | Monthly sales, order volume and average order value |

## Limitations
- This is historical observational data, not a current assessment of Olist.
- Eight delivered orders with missing delivery dates were excluded from delivery calculations.
- Delivery rating comparisons exclude orders without matching reviews. Association does not establish causation.
- Category delivery comparisons require at least 100 orders; rating comparisons require at least 100 reviewed orders. Multi-category orders may contribute to multiple categories.
- Repeat purchase rate reflects the observed dataset window, not cohort retention or customer lifetime value.
- Early and late dataset periods may have incomplete coverage.
- Costs, margins and inventory availability were not analyzed. Recommendations are hypotheses to validate, not proven interventions.
