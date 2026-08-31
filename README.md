# What Makes an Olist Customer Come Back?
96.9% of Olist customers never ordered again. What separates the 3% who did?

[View the interactive dashboard on Tableau Public](https://public.tableau.com/views/OlistCustomerRetention_17881288043590/OlistCustomerRetention)

**FINDINGS**

**Almost nobody comes back.** Of 96,096 customers, only 2,997 ever placed a second order. 

**Delivery timing matters, just by a little.** On-time first deliveries returned at 3.4% against 2.8% for late ones. Real, but a 0.6 point gap across 7,610 late customers.

**Satisfaction barely predicts anything.** Return rates ran 3.4% to 3.8% across all five review scores, with no clean upward trend. Customers who gave 1 star returned as often as those who gave 5.

**What they bought predicts most.** Appliance buyers returned at 13.4%, four times the site-wide rate. The spread across categories, 3.1% to 13.4%, is ten times wider than anything first-order experience explained.

**But the best segment is tiny.** Only 731 customers started with appliances. bed_bath_table produced 563 repeat customers from 10,564, more than five times the volume at a 5.3% rate.

**The recommendation.** Fixing delivery is worth roughly 0.6 points of retention. Acquiring appliance buyers is worth ten times that per customer, but the segment is too small to move the business alone. The stronger play is targeting acquisition toward high-return categories at scale, using bed_bath_table and furniture_decor as the volume anchors, rather than spending to marginally improve fulfillment.

**DATA**

[Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

**Downloaded 2026-08-04**

**METHOD**

* **Customer ID:** Used `customer_unique_id`, not `customer_id`, because Olist creates a new `customer_id` for each order.
* **First order:** Identified each customer’s first order using `MIN(order_purchase_timestamp)`, then linked it to delivery dates, review score, and category.
* **Returns:** Defined as customers with `order_count > 1`, calculated using conditional aggregation.
* **Late deliveries:** Defined as delivery after the estimated date. Orders without a delivery date were excluded.
* **Return rate:** Calculated in Tableau as `SUM(Returned) / SUM(Customers)` to properly weight categories by customer volume.
* **Category analysis:** Excluded categories with fewer than 500 first-time customers to reduce volatility from small sample sizes.
* **SQL structure:** Used two views to keep the analysis queries short and consistent.

**LIMITATIONS**

**Correlation, not causation:** The relationships found do not prove cause and effect. Higher returns or better delivery may reflect customer or seller differences rather than Olist’s actions.


**Customers can appear in multiple categories:** A customer buying from multiple categories is counted once in each category, which can affect category-level results.

  
**Appliance sample size:** The finding is based on 731 customers and 98 returners, so the 13.4% rate has some uncertainty and should not be treated as exact.

**Short retention window:** The two-year dataset gives later customers less time to make repeat purchases, which may understate repeat rates for newer cohorts.
  
**Marketplace model:** Olist connects customers with independent sellers, so low repeat rates may reflect the marketplace business model rather than a retention problem.

**Written in SQLite. Visualized in Tableau Public.**

James Puii | [Linkedin](https://www.linkedin.com/in/james-puii-md/) | [Tableau Public](https://public.tableau.com/app/profile/james.puii/vizzes)
