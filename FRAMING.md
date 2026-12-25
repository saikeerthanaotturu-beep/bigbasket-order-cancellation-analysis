# Business Problem Framing

## 1. Understanding the Problem

BigBasket operates stores across Telangana and Andhra Pradesh. The company has noticed that order cancellations increased during October–November 2026 compared with August–September 2026.

Different teams have their own explanations for this increase. The Operations team suspects store-related issues, Marketing thinks customer behaviour may have changed, and Finance has raised concerns about store performance.

Instead of accepting these explanations directly, I will analyse the available order, customer and store data to understand where the cancellations increased and what might be contributing to them.

## 2. Main Business Question

What factors are associated with the increase in order cancellations during October–November 2026 compared with August–September 2026, and which stores or customer groups should the Operations team investigate first?

## 3. Scope of the Analysis

The analysis will focus on the following:

- **Period 1:** 1 August to 30 September 2026.
- **Period 2:** 1 October to 30 November 2026.
- **Location:** Five cities across Telangana and Andhra Pradesh.
- **Stores:** Nine stores included in the project dataset.
- **Data used:** Cleaned order data, customer details and store details.
- **Main focus:** Understanding changes in order cancellation rates.

Orders will be grouped into periods based on their order date.

## 4. Main Metric

The main metric used in this project is the cancellation rate.

**Cancellation Rate = (Cancelled Orders / Total Orders) × 100**

To understand how much the rate changed, I will subtract the Period 1 rate from the Period 2 rate.

**Change = Period 2 Rate − Period 1 Rate**

The difference will be shown in percentage points.

## 5. Hypotheses to Investigate

These are possible reasons for the increase in cancellations. I will check them using SQL before drawing any conclusions.

### H1. Customer Sign-up Channel

I want to check whether customers who signed up through the website cancelled more orders than app and referral customers during October–November.

- **Columns required:** status, order_date, customer_id and sign_up_channel.
- **How I will test it:** Join the orders and customers tables, then calculate the cancellation rate for each sign-up channel.
- **Limitation:** This can show which channel has a higher cancellation rate, but it cannot explain the exact reason behind customer cancellations.

### H2. Dark-store Website Orders

I want to find out whether website orders placed at dark stores contributed significantly to the increase in cancellations.

- **Columns required:** status, order_date, store_code, customer_id, store_type, sign_up_channel and order_value.
- **How I will test it:** Compare the number of orders, cancellation rates and cancelled order values for this group across both periods.
- **Limitation:** The data can show the contribution of this group, but it cannot confirm the exact cause of the cancellations.

### H3. Vijayawada Central

I want to check whether Vijayawada Central really has a higher cancellation rate than the overall cluster during October–November.

- **Columns required:** status, order_date, store_code, store_name and city.
- **How I will test it:** Calculate the cancellation rate for Vijayawada Central and compare it with the overall cluster rate.
- **Limitation:** A higher cancellation rate alone is not enough to conclude that the store manager is responsible.

### H4. Guntur Brodipet

I want to investigate whether Guntur Brodipet's high cancellation percentage is affected by its low number of orders.

- **Columns required:** status, order_date, store_code and store_name.
- **How I will test it:** Check the total number of orders and cancelled orders, then calculate its cancellation rate.
- **Limitation:** A store needs at least 20 orders in a period to be considered reliable for ranking. If it has fewer than 20 orders, I will not rank it against other stores.

### H5. Delivery Delays

I also want to check whether slow deliveries could have caused the increase in cancellations.

- **Columns available:** delivery_date, order_date and status.
- **How I will test it:** The available data is not sufficient to reliably test this hypothesis.
- **Reason:** Cancelled orders do not have delivery dates. The dataset also does not provide promised delivery times or dispatch timestamps, so I cannot measure whether cancelled orders experienced delays.

## 6. Assumptions and Decisions

1. I will use the order date to separate the two periods.
2. Cancellation rate will be calculated using all orders, including both delivered and cancelled orders.
3. The difference between the two cancellation rates will be measured in percentage points.
4. Stores with fewer than 20 orders in a period will not be ranked.
5. I will not blame any store manager based only on cancellation percentages.
6. Missing delivery dates will not be treated as proof of delivery delays.
7. The dataset is synthetic and is provided only for this capstone project.

## 7. Expected Outcome

By completing this analysis, I expect to understand how cancellation rates changed between the two periods, which customer channels and store types are contributing to cancellations, and which stores may need further attention.

The final findings will help the Operations team decide where to investigate further. Any recommendation will be based on the data rather than assumptions or individual blame.