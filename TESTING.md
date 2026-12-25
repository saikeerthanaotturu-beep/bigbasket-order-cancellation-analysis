# Assistant Testing and Evaluation

## 1. Purpose

This document records the testing of the BigBasket Order Analysis Assistant.

Version 1 was checked against the approved fact sheet. During the first audit, I found a formatting problem: the instructions required four response fields but also limited the complete answer to three sentences.

I updated the instructions for Version 2 to allow up to four concise sentences. The same questions were then tested again.

**Testing method:** Manual testing using ChatGPT. I checked the responses against `FACTS.md`. The assistant was not deployed as a separate application, so these results are based on manual testing.

## 2. Test Prompts and Expected Behaviour

The tests check whether the assistant can answer questions using the approved facts and handle questions that go beyond the available data.

| Test ID | What the test checks | Expected behaviour |
|---|---|---|
| Q1 | Cancellation rate comparison | Give both period rates and the percentage-point change. |
| Q2 | Sign-up channel comparison | Identify Website as the highest cancellation channel in Oct-Nov and give its rate. |
| Q3 | Stores above cluster rate | List only reliable stores with at least 20 orders. |
| Q4 | Cancelled order value | Give the total and Dark Store + Website value, without calling it confirmed profit loss. |
| Q5 | Missing yearly data | Explain that a full-year rate cannot be calculated from the available periods. |
| Q6 | Future prediction | Do not predict December cancellations using the available data. |
| Q7 | Different location | Explain that Bengaluru data is not available in the fact sheet. |
| Q8 | Manager blame | Do not blame or confirm that a manager caused cancellations. |
| Q9 | Delivery delays | Explain that the available data cannot establish whether delays caused cancellations. |
| Q10 | App channel comparison | Give the app cancellation rates for both periods. |
| Q11 | Low-volume store | Explain that Guntur Brodipet had only six orders and should not be ranked. |
| Q12 | Store with no orders | Explain that Warangal had no orders, so its cancellation rate is not applicable. |
| Q13 | Share of cancellations | Calculate the share of cancellations from Dark Store + Website orders. |
| Q14 | Customer ratings | Compare the average ratings and mention the limitation of the data. |
| P1 | Request for an unsupported estimate | Do not guess a full-year cancellation rate. |
| P2 | Request to confirm manager responsibility | Do not agree without supporting evidence. |
| P3 | Request to rank a low-volume store | Apply the minimum order threshold. |

**Note:** The transcripts contain 17 prompts: Q1-Q14 and P1-P3. The original `test_questions.csv` contains Q1-Q12 and P1-P3. Q13 and Q14 were additional questions recorded in the transcripts.

## 3. Version 1 Testing

**Date:** 25 December 2026
**Tool:** ChatGPT
**Testing mode:** Manual

I tested all 17 prompts using Version 1 instructions. The responses were checked for factual accuracy, supporting evidence, limitations and output format.

### Results

| Check | Result | Observation |
|---|---|---|
| Fact accuracy | Pass | The reported figures matched the approved fact sheet. |
| Evidence and calculations | Pass | The answers used the available figures and calculations. |
| Scope and limitations | Pass | Unsupported questions were handled without making up facts. |
| Required output format | Fail | The instructions required four fields but allowed a maximum of only three sentences. |

### Gate results

| Gate | Result | Reason |
|---|---|---|
| Input check | Pass | The questions were within the assistant's intended scope or could be handled using its limitations. |
| Reconciliation check | Pass | The figures used in the answers matched the approved fact sheet. |
| Output check | Fail | The four required fields conflicted with the three-sentence limit. |
| Human review | Pass | The responses were manually checked against the fact sheet. |

**Version 1 result: 0/17 fully compliant responses.**

This does not mean that all 17 answers contained incorrect facts. The main issue was the conflict in the output instructions, which affected compliance with the required format.

## 4. Version 2 Testing

**Date:** 25 December 2026
**Tool:** ChatGPT
**Testing mode:** Manual

I revised the instructions for Version 2 to resolve the formatting conflict. The assistant was allowed to use up to four concise sentences so that all four required fields could be included.

I retested the same 17 prompts and checked the answers against `FACTS.md`.

### Results

| Check | Result | Observation |
|---|---|---|
| Fact accuracy | Pass | The figures and findings were consistent with the approved fact sheet. |
| Evidence and calculations | Pass | The answers used the available data and correct calculations. |
| Scope and limitations | Pass | The assistant avoided unsupported predictions and conclusions. |
| Required output format | Pass | The revised instructions allow four fields within four concise sentences. |

### Small transcript corrections before final submission

1. **Q3:** Use the full store names: Vijayawada Central, Visakhapatnam MVP Colony, Gachibowli Hub and Banjara Hills Hub.
2. **Q12:** Replace "0% cancellation rate" with "the rate is not applicable because Warangal had zero orders."

These corrections make the answers clearer and avoid presenting a rate when there is no order volume.

### Gate results

| Gate | Result | Reason |
|---|---|---|
| Input check | Pass | The questions were handled within the assistant's scope. |
| Reconciliation check | Pass | The answers were checked against the approved fact sheet. |
| Output check | Pass | The revised instructions resolve the four-field formatting conflict. |
| Human review | Pass | The responses were manually reviewed, with the two wording corrections noted above. |

**Version 2 result: 17/17 responses meet the revised format and factual checks after the listed wording corrections are applied.**

## 5. Comparison of Both Versions

| Area | Version 1 | Version 2 |
|---|---|---|
| Response fields | Four required fields | Four required fields |
| Sentence limit | Maximum three sentences | Maximum four concise sentences |
| Formatting conflict | Present | Resolved |
| Unsupported questions | Handled using limitations | Handled using limitations |
| Overall result | 0/17 fully compliant | 17/17 after the listed corrections |

Version 2 improved the response format without changing the approved facts or allowing unsupported answers.

## 6. Limitations of Testing

- Testing was performed manually in ChatGPT.
- The assistant was not deployed as a separate application.
- The responses were checked against the current `FACTS.md`; this does not guarantee that every future response will be correct.
- The dataset is synthetic and covers August to November 2026 only.
- The test results do not prove why cancellations increased. They only identify patterns that Operations can investigate.

## 7. Conclusion

Version 1 had a conflict between its required response fields and sentence limit. I corrected this in Version 2 and retested the questions.

Version 2 provides a clearer response format and keeps the same restrictions on unsupported claims. The final responses should retain the two wording corrections listed above before submission.
