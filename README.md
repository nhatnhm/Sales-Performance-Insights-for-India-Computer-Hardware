# Background And Overview
AtliQ Hardware supplies computer hardware and peripherals to 38 customers across India. Its customers are brick-and-mortar retailers and e-commerce platforms.

The Sales Director wants to know how sales are changing, which customers are behind the change, and what to do first. This project builds a Power BI dashboard that answers these questions, and states which questions the data cannot answer.

The dashboard has five main pages and one customer detail page:
- **Overview**: how much revenue changed, and four actions with an owner for each
- **Customers**: which customers fell more than their normal ups and downs
- **What changed**: units, prices, products no longer bought, and products newly bought
- **Pricing**: accounts that pay less than other customers for the same product codes
- **Data check**: tests of the data, and what to fix first
- **Customer detail**: one page per customer, for a sales call

The Power BI dashboard can be downloaded [here](https://github.com/nhatnhm/Sales-Performance-Insights-for-India-Computer-Hardware/tree/main/Visualization).

The SQL queries used to clean and prepare the data can be found [here](https://github.com/nhatnhm/Sales-Performance-Insights-for-India-Computer-Hardware/tree/main/Data%20cleaning).

# Data Structure & Initial Checks
The database has five tables: customers, date, markets, products and transactions. The sales table joins to the other four tables in a star schema.

![Data Structure](Data/Data_Structure.png)

The sales data runs from 4 October 2017 to 26 June 2020. June 2020 is not complete, so the dashboard compares the latest 12 full months (**June 2019 to May 2020**) with the 12 months before.

# Executive Summary
Revenue fell **13.8%** in one year, from **372.3 million** to **320.9 million INR**. All 12 months were lower than the same month a year before.

![Overview](Visualization/Overview.png)

## Key Insights
**The fall is broad, and no customer was lost**
- 28 of 38 customers bought less. For 10 customers the fall is larger than their normal weekly variation. Only 1 customer clearly bought more.
- The largest customer, **Electricalsara Stores**, fell 14.9%. All other customers together fell 13.0%.

![Customers](Visualization/Customers.png)

**Large sales explain most of the fall**
- A large sale is one sales line of 10,000 INR or more. These lines are 82% of revenue and 88% of the fall.
- The number of large sales fell 12.6%, from 6,859 to 5,997. Their average value changed little.

![What changed](Visualization/What_changed.png)

**12 accounts pay less than others for the same product codes**
- Their prices were lower in each of the six half-years. In the first half of 2020, the gap was at most 4.9 million INR.
- Contracts, product versions and data entry can also explain this gap. It is a list to review, not proof of wrong prices.

![Pricing](Visualization/Pricing.png)

**The recorded cost cannot support a profit analysis**
- Recorded margins are spread evenly from -35% to 40%. The same sale (same customer, product, quantity and price) appears 221 times with 72 different margins.
- The order of customers by margin does not repeat from one year to the next (rank correlation -0.17). The order by revenue does (0.97).
- For this reason, the dashboard does not rank customers, products or cities by profit.

![Data check](Visualization/Data_check.png)

# Recommendations
| Action | Owner |
|---|---|
| Call the five customers that lost the most in large sales: Electricalsara Stores, Nixon, Electricalslytical, Control and Leader. Ask what changed. For Leader, the fall is not larger than its normal variation yet. | Sales manager |
| Agree a yearly plan with Electricalsara Stores (43% of revenue) and check its credit limit. | Key account manager |
| Check the contracts and product versions of the 12 accounts with low prices before any price change. | Pricing lead |
| Get the real purchase cost, then measure profit by customer and product. | Data team |

# Limits
- This is a practice dataset. The recorded cost looks simulated.
- 43.3 million of the 51.4 million INR fall came before the lockdown in India started on 25 March 2020. The data cannot show how much the lockdown added after that date.
- The data shows what changed, not why. It has no stock, discount, return, target or competitor data.
- 59 product codes have no product type in the product table. They bring almost half of all revenue.
- Two sales in US dollars use one fixed exchange rate (83.14).

# Method
- **Model**: star schema, 139 measures and 12 user-defined DAX functions. The model was built from code with the help of an AI assistant.
- **Check**: 4,087 dashboard values under 67 filter selections were calculated again in Python from the source tables. There were no differences.
