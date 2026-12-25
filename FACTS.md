# BigBasket – SQL Facts and Findings

## Scope of this analysis

This analysis uses the synthetic BigBasket dataset supplied for the capstone. It covers nine stores across five cities in Telangana and Andhra Pradesh.

I compared orders placed from 1 August to 30 September 2026 (Period 1) with orders placed from 1 October to 30 November 2026 (Period 2). The period is based on the order date.

A reliable store or group has at least 20 orders in the period. Smaller groups are not ranked.

## 1. Main facts

| ID | Statement | Scope | Source |
|---|---|---|---|
| F01 | There were 700 orders, 41 cancellations and 659 delivered orders. The cancellation rate was 5.9%. | Period 1 | `sql/01_periods.sql` |
| F02 | There were 887 orders, 121 cancellations and 766 delivered orders. The cancellation rate was 13.6%. | Period 2 | `sql/01_periods.sql` |
| F03 | The cancellation rate increased by 7.7 percentage points between the two periods. | Period 1 vs Period 2 | `sql/01_periods.sql` |
| F04 | The value of cancelled orders was ₹34,250 in Period 1 and ₹99,236 in Period 2. | Both periods | `sql/01_periods.sql` |
| F05 | Delivered order revenue was ₹571,318 in Period 1 and ₹678,491 in Period 2. | Both periods | `sql/01_periods.sql` |
| F06 | Website sign-ups had a cancellation rate of 3.9% in Period 1 and 31.3% in Period 2. | Both periods | `sql/03_by_channel.sql` |
| F07 | App sign-ups had cancellation rates of 6.6% and 6.2%. Referral sign-ups had rates of 6.0% and 5.5%. | Period 1 vs Period 2 | `sql/03_by_channel.sql` |
| F08 | In Period 2, the Dark Store and Website sign-up group had 168 orders, of which 80 were cancelled. Its cancellation rate was 47.6%. | Period 2 | `sql/04_store_type_channel.sql` |
| F09 | The value of cancelled orders in the Dark Store and Website group increased from ₹9,425 to ₹67,504. | Period 1 vs Period 2 | `sql/04_store_type_channel.sql` |
| F10 | Outside the Dark Store and Website group, there were 719 orders and 41 cancellations in Period 2. The cancellation rate was 5.7%. | Period 2 | `sql/08_extra_facts.sql` |
| F11 | Four reliable stores were above the Period 2 cluster cancellation rate of 13.6%. | Period 2; at least 20 orders per store | `sql/05_vs_company.sql` |
| F12 | Vijayawada Central had 125 orders and 35 cancellations, giving it a 28.0% cancellation rate. Its Period 1 rate was 4.4%. | Both periods | `sql/02_by_store.sql` |
| F13 | The other three reliable stores above the Period 2 cluster rate were Visakhapatnam MVP Colony (19.1%), Gachibowli Hub (17.9%) and Banjara Hills Hub (15.7%). | Period 2 | `sql/05_vs_company.sql` |
| F14 | Guntur Brodipet had a 50.0% cancellation rate, but only six orders. It was not ranked because it did not meet the 20-order minimum. | Period 2 | `sql/02_by_store.sql` |
| F15 | Ameerpet Mart, Vijayawada Bypass and Visakhapatnam Gajuwaka were below the Period 2 cluster cancellation rate. Their rates were 7.9%, 1.1% and 5.7%, respectively. | Period 2; at least 20 orders | `sql/08_extra_facts.sql` |
| F16 | The average number of website orders per reliable Dark Store was 35.75 in Period 1 and 40.50 in Period 2. There were four reliable Dark Stores in each period. | Both periods | `sql/10_dark_store_website_average.sql` |
| F17 | There were 47 customers who signed up but had never placed an order: 24 app, 16 website and 7 referral customers. | All available customer records | `sql/06_never_ordered.sql` |
| F18 | The average rating among delivered orders with a recorded rating was 3.72 in Period 1 and 3.77 in Period 2. | Both periods | `sql/08_extra_facts.sql` |
| F19 | No cancelled order had a delivery date in the cleaned dataset. | All clean orders | `sql/08_extra_facts.sql` |
| F20 | Average delivered spend per customer with at least one delivered order was ₹3,149.15. | All clean orders | `sql/08_extra_facts.sql` |

## 2. Store comparison

The Period 2 cluster cancellation rate was 13.6%.

| Store | Period 1 orders | Period 1 rate | Period 2 orders | Period 2 rate |
|---|---:|---:|---:|---:|
| Banjara Hills Hub | 90 | 12.2% | 140 | 15.7% |
| Ameerpet Mart | 104 | 3.8% | 126 | 7.9% |
| Gachibowli Hub | 88 | 4.5% | 95 | 17.9% |
| Vijayawada Central | 90 | 4.4% | 125 | 28.0% |
| Vijayawada Bypass | 85 | 1.2% | 87 | 1.1% |
| Visakhapatnam MVP Colony | 97 | 4.1% | 115 | 19.1% |
| Visakhapatnam Gajuwaka | 146 | 8.9% | 193 | 5.7% |
| Guntur Brodipet | 0 | Not available | 6 | 50.0% |
| Warangal Hanamkonda | 0 | Not available | 0 | Not available |

Guntur Brodipet opened on 26 October 2026 and Warangal Hanamkonda opened on 20 November 2026. Neither had enough orders for a reliable store comparison in Period 2.

The three stores below the Period 2 cluster rate had these opening dates:

| Store | Cancellation rate | Opening date |
|---|---:|---|
| Ameerpet Mart | 7.9% | 2 August 2023 |
| Vijayawada Bypass | 1.1% | 9 November 2023 |
| Visakhapatnam Gajuwaka | 5.7% | 14 February 2025 |

Source for store counts and rates: `sql/02_by_store.sql`

Source for opening dates and stores below the cluster rate: `sql/08_extra_facts.sql`

## 3. Average Dark Store website order counts

I used the four Dark Stores with at least 20 orders in each period and calculated their average website order count.

| Period | Reliable Dark Stores | Average website orders per store |
|---|---:|---:|
| Aug–Sep 2026 | 4 | 35.75 |
| Oct–Nov 2026 | 4 | 40.50 |

The average increased by 4.75 orders per store. This shows that website order volume increased, but it does not by itself explain the increase in cancellations.

Source: `sql/10_dark_store_website_average.sql`

## 4. Customers who never ordered

| Sign-up channel | Customers who never ordered |
|---|---:|
| App | 24 |
| Website | 16 |
| Referral | 7 |
| **Total** | **47** |

Source: `sql/06_never_ordered.sql`

## 5. High-spending customers

The following customers had the highest delivered spend among the customers returned by the high-spender query.

| Customer ID | Customer name | Sign-up channel | Delivered orders | Total spent (₹) |
|---|---|---|---:|---:|
| 1377 | Vikram Raj | App | 9 | 10,415 |
| 1098 | Harika Kumar | App | 10 | 10,054 |
| 1182 | Naveen Sharma | Referral | 10 | 10,048 |
| 1068 | Sneha Sharma | App | 9 | 9,297 |
| 1199 | Harika Raj | App | 7 | 8,902 |
| 1279 | Arjun Kasula | Website | 9 | 8,856 |
| 1065 | Priya Krishna | Referral | 10 | 8,752 |
| 1123 | Arjun Sharma | Referral | 8 | 8,599 |
| 1318 | Charan Prasad | Website | 8 | 8,449 |
| 1265 | Ravi Yadav | App | 7 | 8,385 |

Source: `sql/07_high_spenders.sql`

## 6. Questions this dataset cannot answer

| Question | Why it cannot be answered | Missing data needed |
|---|---|---|
| What was the cancellation rate for the whole of 2026? | The dataset only covers August to November. | January to July and December orders |
| What will the cancellation rate be in December? | Future orders are not available. | December order data and historical trends |
| How does Bengaluru compare with this cluster? | There are no Bengaluru records. | Bengaluru store and order data |
| Did the Vijayawada Central manager cause the increase? | Store-level rates do not show individual responsibility. | Dispatch records, staffing records and operational activity |
| Did slow deliveries cause cancellations? | Cancelled orders have no delivery date, and promised delivery times are missing. | Order placement, dispatch, promised and actual delivery timestamps |
| Why did app customer cancellations increase? | The dataset shows sign-up channel but not the reason for cancellation. | Payment, inventory, app error and cancellation reason records |
| Were payment failures responsible for cancellations? | No payment information is included. | Payment status, failure codes and transaction logs |
| Were products out of stock when orders were cancelled? | No product or inventory information is available. | Product-level orders and inventory snapshots |
| Which individual products had the most cancellations? | The order data does not contain product or SKU details. | Order-item and product tables |

## 7. Reconciliation checks

I ran the following checks against the cleaned orders table. Every difference was zero.

| Check | Expected | Actual | Difference |
|---|---:|---:|---:|
| All clean orders | 1,587 | 1,587 | 0 |
| Period 1 orders | 700 | 700 | 0 |
| Period 2 orders | 887 | 887 | 0 |
| Period 1 cancellations | 41 | 41 | 0 |
| Period 2 cancellations | 121 | 121 | 0 |
| Period 1 delivered orders | 659 | 659 | 0 |
| Period 2 delivered orders | 766 | 766 | 0 |
| Period 2 Dark Store and Website orders | 168 | 168 | 0 |
| Period 2 Dark Store and Website cancellations | 80 | 80 | 0 |
| Period 2 orders outside that group | 719 | 719 | 0 |
| Period 2 cancellations outside that group | 41 | 41 | 0 |

Source: `sql/09_reconciliation.sql`

## 8. Main findings

1. The overall cancellation rate increased from 5.9% to 13.6%.
2. The biggest change was in the Dark Store and Website sign-up group, where the Period 2 cancellation rate reached 47.6%.
3. Vijayawada Central had the highest cancellation rate among reliable stores in Period 2, at 28.0%.

These findings help identify where Operations should investigate. They do not prove the cause of cancellations or establish that a particular employee or manager is responsible.

## 9. Notes on interpreting the numbers

- Cancellation rate is calculated as cancelled orders divided by all orders, multiplied by 100.
- The change in cancellation rate is the Period 2 rate minus the Period 1 rate, expressed in percentage points.
- The value of cancelled orders is the sum of order values for cancelled orders. It is not confirmed lost profit.
- Average ratings include only delivered orders with a recorded rating.
- Average delivered spend is calculated for customers with at least one delivered order.
- Small groups with fewer than 20 orders are not ranked.
- The dataset is synthetic and should not be treated as actual BigBasket customer or operational data.
