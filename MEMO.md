# Operations Review Memo

**To:** Sridevi Gadde, Head of Operations
**From:** Data Analyst
**Subject:** Increase in BigBasket Order Cancellations â€“ Octoberâ€“November 2026

## Decision

Operations should first investigate Dark Store + Website orders and review the four reliable stores above the Octoberâ€“November cluster cancellation rate before making operational changes.

## What the data supports

The overall cancellation rate increased from **5.9% to 13.6%**, a rise of **7.7 percentage points**. The main area to investigate is Dark Store + Website orders, where the cancellation rate reached **47.6%** in Octoberâ€“November. This group accounted for 80 of the 121 cancellations during that period.

## What it cannot tell

- The data does not establish why cancellations increased or prove that the website sign-up channel caused them.
- It cannot confirm delivery delays, employee responsibility or actual profit lost from cancelled orders.

## Trust and review

The assistant can compare the documented periods, calculate supported rates and highlight areas for investigation. It must not invent missing figures, predict future results, claim causation or assign blame. Sridevi Gadde and the Operations team should review the findings and supporting SQL before making business decisions.

## Next check

Before making a decision about a store or person, Operations should audit individual cancelled orders against their cancellation reasons, dispatch records and promised delivery times. These details are not available in the current fact sheet.

---

# Additional Answers

## 1. Which fact sheet number would you trust least?

I would be most cautious about F14. It is based on only six orders, including three cancellations. The percentage is mathematically correct, but the small sample makes it unsuitable for a reliable store ranking. I would treat it as a point for further checking, not as proof that the store is performing worst.

## 2. What would rules without gates have got wrong in your tests?

Without validation gates, the assistant could have repeated unsupported claims, such as blaming the Vijayawada Central manager or saying delivery delays caused cancellations. It could also have ranked Guntur Brodipet using only its 50% rate without considering the six-order sample.

## 3. What would you add to the fact sheet?

I would add cancellation reasons, promised delivery times, dispatch timestamps and actual delivery times. These fields would help investigate whether cancellations are linked to delivery delays or other operational issues. They would make the analysis more useful when deciding what Operations should check next.
