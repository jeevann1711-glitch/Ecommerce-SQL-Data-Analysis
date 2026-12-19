# Business Insights — E-Commerce SQL Analysis

## Analysis scope

Synthetic e-commerce transactions from January–November 2026. Monetary results are in INR. Revenue is calculated as quantity × unit price for delivered orders only. Findings are illustrative rather than evidence of real market behavior.

## Key performance indicators

| Metric | Result | SQL query |
|---|---:|---|
| Total customers | 200 | Q4 |
| Total orders | 700 | Q18 (sum) |
| Delivered orders | 578 (82.57%) | Q18 |
| Delivered sales revenue | INR 1,736,265 | Q10 |
| Cancelled orders | 70 (10%) | Q18 |
| Processing orders | 52 (7.43%) | Q18 |

## Findings and recommendations

### 1. Monthly sales performance (Q11)
October 2026 has the highest delivered revenue (INR 254,863). Review monthly trends before designing promotions or planning inventory. This short synthetic period cannot establish seasonality.

### 2. Product category performance (Q12)
Home & Kitchen contributes INR 537,060 (30.93% of delivered sales), the largest category. Electronics ranks second with INR 435,971. A business could test targeted promotions, while also monitoring profit margins, which are not available here.

### 3. Best-selling products by revenue (Q13)
Air Fryer leads delivered product revenue at INR 167,976. Monitor availability of high-revenue products and test related cross-selling opportunities.

### 4. Customer analysis (Q8, Q14, Q15)
Customer 002 is the highest-spending customer at INR 48,715. Twenty-one customers have never placed an order. A business could test retention campaigns for returning customers and targeted onboarding for inactive customers.

### 5. Products without orders (Q9)
Two products have never been ordered. Review catalog visibility and customer demand before changing inventory decisions.

### 6. Order status analysis (Q18)
The cancellation rate is 10% (70 out of 700 orders). Collect cancellation reasons to investigate potential stock, payment or fulfillment issues. Reasons are not recorded in this dataset.

### 7. Payment analysis (Q19)
Card is the most frequently used successful payment method (149 paid orders). UPI has the highest total paid amount (INR 488,241). Maintain multiple payment choices and monitor actual payment success rates before changing the mix.

### 8. Query optimization (Q21–Q23)
Before the date index is created, SQLite reports a full scan of the orders table. After creation, the query plan uses idx_orders_date for an indexed search. This demonstrates improved access strategy, not measured runtime improvement.

## Limitations

- AI-assisted synthetic dataset, not actual company records.
- No profit margins, tax, shipping expense or cancellation reasons.
- Recommendations are hypothetical and need validation with real business data.
- Execution plans were compared; no formal performance benchmark was conducted.

## Conclusion

SQL enables a business analyst to transform structured transaction records into insights about revenue, product demand, customer behavior and operational performance. The analysis uses filtering, aggregation, joins, subqueries, views and indexing to address practical analytics questions.
