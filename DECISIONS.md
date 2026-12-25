# Assumptions and Decisions

This file records the main decisions I made while cleaning the data, analysing cancellations and preparing the BigBasket Operations Assistant.

## 1. Data Cleaning Decisions

**Duplicate orders**

- Decision: Keep one record for each repeated `order_id` and remove the remaining duplicates.
- Alternative rejected: Keep all repeated records.
- Reason: Repeated order IDs could inflate order counts and affect cancellation rates.

**Invalid order values**

- Decision: Quarantine blank, negative and unusually high order values above ₹1,00,000.
- Alternative rejected: Replace invalid values with an estimated amount.
- Reason: There was no reliable information to determine the correct value.

**Missing customer IDs**

- Decision: Retain orders with blank customer IDs when the other order information is valid.
- Alternative rejected: Remove every order without a customer ID.
- Reason: These orders can still be included in store and order-level analysis.

**Missing ratings and delivery dates**

- Decision: Preserve missing values instead of filling them with assumed values. Ratings outside the 1–5 range were treated as blank.
- Alternative rejected: Assign default ratings or delivery dates.
- Reason: Estimated values could create misleading results.

**High-value order**

- Decision: Retain the ₹52,400 delivered order from Ameerpet Mart and flag it for review.
- Alternative rejected: Remove it only because its value is unusually high.
- Reason: Its other order details were valid, and the generator intentionally included this record.

## 2. Analysis Decisions

**Comparison periods**

- Decision: Use August–September 2026 as Period 1 and October–November 2026 as Period 2, based on `order_date`.
- Alternative rejected: Compare individual months or use delivery dates.
- Reason: The business problem specifically asks for a comparison between these two periods.

**Cancellation rate**

- Decision: Calculate cancellation rate as cancelled orders divided by total orders, multiplied by 100.
- Alternative rejected: Calculate cancellations only against delivered orders.
- Reason: The total number of orders is the correct denominator for this comparison.

**Reliable store comparison**

- Decision: Include stores with at least 20 orders in the period when ranking cancellation rates.
- Alternative rejected: Rank every store regardless of order volume.
- Reason: A small number of orders can produce an unusually high rate. Guntur Brodipet had a 50% rate from only six orders, so it was not treated as a reliable comparison.

**Zero-order stores**

- Decision: Report the cancellation rate as not applicable when a store has no orders.
- Alternative rejected: Report a 0% cancellation rate.
- Reason: A rate cannot be calculated when the total order count is zero.

**Channel analysis**

- Decision: Describe the channel as the customer's sign-up channel.
- Alternative rejected: Treat it as the channel through which the order was placed.
- Reason: The dataset records sign-up channel, not the actual order-placement channel.

**Dark Store + Website analysis**

- Decision: Define this group as orders from Dark Stores linked to customers with a website sign-up channel.
- Alternative rejected: Treat every website sign-up order as a Dark Store order.
- Reason: Both store type and sign-up channel are needed to identify this group.

## 3. Interpretation Decisions

**Delivery delays**

- Decision: Do not claim that delivery delays caused cancellations.
- Alternative rejected: Assume cancelled orders were caused by late deliveries.
- Reason: Cancelled orders have no delivery date, and promised delivery times and dispatch timestamps are unavailable.

**Store and manager responsibility**

- Decision: Use higher cancellation rates to identify areas for investigation, not to assign blame.
- Alternative rejected: Conclude that a store manager caused the increase.
- Reason: The dataset does not contain enough evidence to establish individual responsibility.

**Cancelled order value**

- Decision: Describe the amount as order value associated with cancellations.
- Alternative rejected: Call it confirmed lost profit.
- Reason: The dataset does not provide actual profit, recovery or accounting information.

**Future predictions**

- Decision: Do not predict December or full-year cancellation rates.
- Alternative rejected: Estimate missing periods using the available months.
- Reason: The dataset only covers August to November 2026.

## 4. Assistant Decisions

**Approved source of information**

- Decision: Use `FACTS.md` as the approved source for numerical answers.
- Alternative rejected: Allow the assistant to invent or estimate missing figures.
- Reason: Answers must remain consistent with the verified SQL analysis.

**Human review**

- Decision: Require Operations to review findings before taking action.
- Alternative rejected: Allow the assistant to make operational or employee-related decisions.
- Reason: The assistant supports analysis but does not replace business judgement.

**Response format**

- Decision: Use four fields: Answer, Evidence, Cannot tell and Human review.
- Alternative rejected: Give unsupported or overly broad answers without explaining their limits.
- Reason: The format makes the answer, supporting information and limitations clear.

**Version 2 revision**

- Decision: Allow up to four concise sentences, one for each required field.
- Alternative rejected: Keep the Version 1 limit of three sentences.
- Reason: Version 1 required four fields but restricted the full response to three sentences, creating a formatting conflict.

## 5. Dataset Limitation

The dataset is synthetic and was generated for this capstone exercise. The findings describe the supplied dataset only and should not be treated as verified information about actual BigBasket operations.