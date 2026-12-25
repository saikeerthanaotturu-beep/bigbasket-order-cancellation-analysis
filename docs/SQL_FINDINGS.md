# SQL Analysis Findings – BigBasket Capstone

## Introduction

In this file, I have documented the results obtained from the SQL queries performed on the cleaned BigBasket order dataset.

The main purpose of this analysis is to understand why order cancellations increased during October–November 2026 compared with August–September 2026. I have started by comparing overall cancellation rates and then looked at customer sign-up channels to identify where the increase is happening.

---

## Query 01 – Cancellation Rate Comparison

I first compared the order performance between August–September 2026 and October–November 2026.

| Metric | Aug–Sep 2026 | Oct–Nov 2026 |
|---|---:|---:|
| Total orders | 700 | 887 |
| Cancelled orders | 41 | 121 |
| Delivered orders | 659 | 766 |
| Cancellation rate | 5.9% | 13.6% |
| Cancelled order value | ₹34,250 | ₹99,236 |
| Delivered order value | ₹571,318 | ₹678,491 |

### Key observations

1. The cancellation rate increased from 5.9% to 13.6%, which is a rise of 7.7 percentage points.
2. The number of cancelled orders increased from 41 to 121.
3. The value associated with cancelled orders increased from ₹34,250 to ₹99,236.
4. Total order volume also increased from 700 to 887.

### My interpretation

The increase in cancellations is much higher than the increase in total order volume. This indicates that order growth alone cannot explain the change. I need to investigate customer channels and store-level performance to understand where the problem is concentrated.

*Note: Cancelled order value represents the value of orders that were cancelled. It should not automatically be considered confirmed financial loss.*

---

## Query 02 – Channel-wise Cancellation Analysis (October–November)

Next, I analysed cancellation rates across different customer sign-up channels during October–November 2026.

| Sign-up channel | Total orders | Cancelled orders | Delivered orders | Cancellation rate |
|---|---:|---:|---:|---:|
| Website | 275 | 86 | 189 | 31.3% |
| App | 452 | 28 | 424 | 6.2% |
| Referral | 128 | 7 | 121 | 5.5% |
| Unknown | 32 | 0 | 32 | 0.0% |

### Key observations

1. Website customers had the highest cancellation rate at 31.3%.
2. App customers had a cancellation rate of 6.2%.
3. Referral customers had the lowest cancellation rate at 5.5%.
4. Out of 121 cancelled orders, 86 belonged to the website channel.
5. The Unknown category contains orders where the customer ID was missing or could not be matched to a customer record.

### My interpretation

The website channel stands out because its cancellation rate is much higher than the other channels. This makes website orders an important area to investigate further.

However, this result only shows an association with the channel. It does not explain the exact reason why these orders were cancelled.

---

## Query 03 – Channel-wise Comparison Across Both Periods

To understand whether the problem was already present earlier or developed during October–November, I compared the cancellation rates of all channels across both periods.

| Period | Sign-up channel | Total orders | Cancelled orders | Cancellation rate |
|---|---|---:|---:|---:|
| Aug–Sep | Unknown | 22 | 3 | 13.6% |
| Aug–Sep | App | 334 | 22 | 6.6% |
| Aug–Sep | Referral | 116 | 7 | 6.0% |
| Aug–Sep | Website | 228 | 9 | 3.9% |
| Oct–Nov | Website | 275 | 86 | 31.3% |
| Oct–Nov | App | 452 | 28 | 6.2% |
| Oct–Nov | Referral | 128 | 7 | 5.5% |
| Oct–Nov | Unknown | 32 | 0 | 0.0% |

### Key observations

1. Website cancellation rate increased significantly from 3.9% to 31.3%.
2. App cancellation rate slightly decreased from 6.6% to 6.2%.
3. Referral cancellation rate decreased from 6.0% to 5.5%.
4. The Unknown category also changed, but it represents orders without a matching customer channel and should not be treated as a normal sign-up channel.
5. The increase in cancellations appears to be mainly concentrated in website orders.

### My interpretation

The comparison shows that website orders are the main area requiring further investigation. Their cancellation rate increased considerably in October–November, while the app and referral channels remained relatively stable.

This suggests that the website channel may be an important contributor to the overall increase in cancellations. Further store-level analysis is needed to understand whether this pattern is concentrated in particular locations or store types.

---

## Overall Findings So Far

Based on the first three SQL queries, I found that:

- The overall cancellation rate increased from 5.9% to 13.6%.
- Cancelled orders increased from 41 to 121.
- Website orders had a cancellation rate of 31.3% during October–November.
- The app and referral channels did not show a similar increase.
- Website orders need further investigation to understand the reasons behind the cancellations.

## Next Steps

I will continue the analysis by looking at store-level cancellation rates and comparing individual stores with the overall cluster cancellation rate.

I will also investigate store types and cancelled order values to identify which areas require more attention from the Operations team.