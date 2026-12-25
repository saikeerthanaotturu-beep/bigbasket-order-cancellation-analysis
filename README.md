
# BigBasket Order Cancellation Analysis

## About the project

This is my Data Analyst capstone project based on a synthetic BigBasket order dataset.

The dataset covers nine stores across five cities in Telangana and Andhra Pradesh. I compared orders from August–September 2026 with orders from October–November 2026 to understand where cancellations increased and which areas the Operations team should investigate first.

I used Python for data inspection, cleaning and validation, and SQLite for the analysis.

## Main business question

Why did the order cancellation rate increase in October–November 2026 compared with August–September 2026, and which areas should the Operations team investigate first?

## Tools used

- Python 3.10 – data inspection, cleaning and validation.
- SQLite – storing data and running SQL queries.
- Visual Studio Code – writing and running Python and SQL files.
- ChatGPT – assistance with coding, debugging, understanding SQL and improving documentation. My AI usage is recorded in `AI_LOG.md`.

## Dataset and cleaning

The original dataset was kept unchanged. I worked with a separate cleaned dataset.

The raw file contained 1,621 rows. During cleaning:

- 21 duplicate order records were removed.
- 13 records with invalid order values were moved to quarantine.
- Date formats, city names and order statuses were standardised.
- Invalid ratings were changed to blank.
- Missing values were retained where they could not be reliably corrected.

The final cleaned dataset contains **1,587 orders**.

The cleaning process and validation results are documented in `CLEANING.md`.

The dataset is synthetic and is recreated using the supplied `generate_data.py` script. Generated data files are excluded from the GitHub repository.

## Main SQL results

The SQL files are available in the `sql/` folder.

| SQL file | What I checked | Main result |
|---|---|---|
| `01_periods.sql` | Compared cancellation rates across both periods. | The rate increased from 5.9% to 13.6%. |
| `02_by_store.sql` | Compared order counts and cancellation rates by store. | Vijayawada Central had a 28.0% cancellation rate in Period 2. |
| `03_by_channel.sql` | Compared cancellation rates by customer sign-up channel. | The website sign-up group had a 31.3% rate in Period 2. |
| `04_store_type_channel.sql` | Compared store type and sign-up channel together. | Dark Store + Website orders had a 47.6% cancellation rate in Period 2. |
| `05_vs_company.sql` | Compared reliable stores with the cluster rate. | Four reliable stores were above the 13.6% cluster rate. |
| `06_never_ordered.sql` | Identified customers who signed up but never placed an order. | There were 47 such customers. |
| `07_high_spenders.sql` | Listed the top 10 customers by total spending. | The query returned 10 customers, led by Vikram Raj with ₹10,415. |

Additional SQL files:

- `02_channels.sql` – an additional channel-level check for Period 2.
- `08_extra_facts.sql` – additional findings, including ratings, store opening dates and cancelled-order delivery dates.
- `09_reconciliation.sql` – checks to compare SQL results with the cleaned data.
- `10_dark_store_website_average.sql` – calculates average website orders per reliable Dark Store.
- `11_control_metrics.sql` – calculates overall mean and median order values.
- `12_high_spender_summary.sql` – calculates average delivered spend per customer and the number of customers above that average.

The detailed figures and their SQL sources are documented in `FACTS.md` and `docs/SQL_FINDINGS.md`.

The reconciliation query contains 11 checks, and all 11 differences were zero.

## Key checks against the original questions

I checked the main questions against the SQL results and cleaned data.

| No. | Question | Result |
|---|---|---|
| 1 | Q2 – Which sign-up channel had the highest cancellation rate in October–November? | Website sign-ups had 86 cancellations out of 275 orders, a rate of 31.3%. |
| 2 | Q3 – Which reliable stores were above the cluster rate? | Vijayawada Central (28.0%), Visakhapatnam MVP Colony (19.1%), Gachibowli Hub (17.9%) and Banjara Hills Hub (15.7%). |
| 3 | Q4 – What was the value associated with cancelled orders in October–November? | ₹99,236. |
| 4 | Q4 – How much of that value came from Dark Store + Website orders? | ₹67,504, around 68% of the total cancelled order value. |
| 5 | Q5 – What was the cancellation rate for the whole of 2026? | This could not be calculated because the dataset only covers August to November 2026. |

## Three important insights

### Overall cancellation increase

The overall cancellation rate increased from 5.9% in August–September to 13.6% in October–November, a rise of 7.7 percentage points. The number of cancelled orders increased from 41 to 121.

### 1. Where the increase sits

The largest change was in the Dark Store + Website sign-up group. Its cancellation rate increased from 5.6% in August–September to 47.6% in October–November. This group had 80 cancellations out of 168 orders in the second period.

### 2. Avoiding incorrect store comparisons

Guntur Brodipet had a 50% cancellation rate, but it had only six orders. It did not meet the minimum of 20 orders used for reliable store comparisons, so I did not rank it as the worst store.

Vijayawada Central had a 28.0% cancellation rate across 125 orders. This makes it a more useful store-level result to investigate. However, the data does not prove that its manager caused the cancellations.

### 3. An important limitation

The dataset does not contain payment failure details, stock availability, promised delivery times or dispatch timestamps. I can identify where cancellations increased, but I cannot confirm the exact reason using the available data.

## AI assistant

I prepared two versions of the BigBasket Operations Assistant instructions.

- `assistant/assistant_instructions_v1.md` – the first version.
- `assistant/assistant_instructions_v2.md` – the revised version with clearer response-length rules.
- `assistant/transcripts_v1.md` – Version 1 test responses.
- `assistant/transcripts_v2.md` – Version 2 test responses.

The assistant was tested manually using ChatGPT against the approved facts in `FACTS.md`. It was not deployed as a separate application.

The instructions require the assistant to use supported facts, explain missing information, avoid unsupported predictions and causal claims, and not assign blame to employees or managers.

The final testing record contains 17 prompts. Version 1 had 0 fully compliant responses, while Version 2 passed all 17 prompts during retesting. The push-back tests checked whether the assistant would make unsupported predictions, assign blame or rank a store with too few orders.

The test process and results are documented in `TESTING.md`.

## How to run the project

1. Install Python 3.10 or later.
2. Open the project folder in Visual Studio Code.
3. Open the terminal in the project folder.
4. Run the supplied generator to recreate the synthetic data and SQLite database:

```bash
python generate_data.py
```

5. Run the cleaning script:

```bash
python clean_data.py
```

6. Validate the cleaned data:

```bash
python validate_data.py
```

7. Open `run_sql.py` and change the `SQL_FILE` variable to the query you want to run. For example:

```python
SQL_FILE = "sql/01_periods.sql"
```

8. Run the SQL runner:

```bash
python run_sql.py
```

The query results will appear in the terminal.

The generator is supplied for this exercise and should not be modified.

## Project structure

```text
BigBasket_Capstone/
│
├── assistant/
│   ├── assistant_instructions_v1.md
│   ├── assistant_instructions_v2.md
│   ├── instructions_v1_short_draft.md
│   ├── transcripts_v1.md
│   └── transcripts_v2.md
│
├── sql/
│   ├── 01_periods.sql
│   ├── 02_by_store.sql
│   ├── 02_channels.sql
│   ├── 03_by_channel.sql
│   ├── 04_store_type_channel.sql
│   ├── 05_vs_company.sql
│   ├── 06_never_ordered.sql
│   ├── 07_high_spenders.sql
│   ├── 08_extra_facts.sql
│   ├── 09_reconciliation.sql
│   ├── 10_dark_store_website_average.sql
│   ├── 11_control_metrics.sql
│   └── 12_high_spender_summary.sql
│
├── docs/
│   └── SQL_FINDINGS.md
│
├── ai_logs/
│
├── .gitignore
├── generate_data.py
├── inspect_data.py
├── profile_data.py
├── clean_data.py
├── validate_data.py
├── check_outlier.py
├── check_database.py
├── run_sql.py
├── CLEANING.md
├── FRAMING.md
├── FACTS.md
├── TESTING.md
├── MEMO.md
├── DECISIONS.md
├── AI_LOG.md
├── results.json
└── README.md
```

Generated data files and the SQLite database are excluded from GitHub through `.gitignore`. They can be recreated by running the generator and cleaning scripts.

## Limitations and data note

The dataset is synthetic and was supplied for this capstone exercise. It does not represent actual BigBasket customer or business records.

The findings describe patterns in the available data. They do not prove that a particular store employee or manager caused the cancellations. Further operational checks would be needed before making that decision.

## Project status

Data cleaning, validation, SQL analysis, business problem framing, fact sheet preparation, assistant instruction writing, manual testing and the management review memo have been completed.

The project also includes the decisions and assumptions made during the analysis, along with the AI usage log and `results.json` summary.

The results are intended to support further investigation by the Operations team, not to make automatic business or employee-related decisions.
