
import csv
import os
from datetime import datetime
from collections import Counter

INPUT_FILE = "orders_raw.csv"
CLEAN_FILE = "data/orders_clean.csv"
QUARANTINE_FILE = "data/orders_quarantine.csv"

os.makedirs("data", exist_ok=True)

# Read the original dataset
with open(INPUT_FILE, "r", encoding="utf-8", newline="") as file:
    reader = csv.DictReader(file)
    raw_rows = list(reader)

# Standardize city names
city_mapping = {
    "hyderabad": "Hyderabad",
    "hyderbad": "Hyderabad",
    "hyd": "Hyderabad",
    "vijayawada": "Vijayawada",
    "visakhapatnam": "Visakhapatnam",
    "vizag": "Visakhapatnam",
    "guntur": "Guntur",
    "warangal": "Warangal"
}

def clean_date(value):
    value = value.strip()

    if not value:
        return ""

    formats = ["%Y-%m-%d", "%d/%m/%Y", "%d-%b-%Y"]

    for date_format in formats:
        try:
            return datetime.strptime(value, date_format).strftime("%Y-%m-%d")
        except ValueError:
            continue

    raise ValueError(f"Unrecognized date format: {value}")

def clean_rating(value):
    value = value.strip()

    if not value:
        return ""

    try:
        rating = int(value)
        if 1 <= rating <= 5:
            return str(rating)
        return ""
    except ValueError:
        return ""

clean_rows = []
quarantine_rows = []
seen_order_ids = set()
duplicate_count = 0
quarantine_reasons = Counter()

for row in raw_rows:

    # Remove duplicate order IDs, keeping the first occurrence
    order_id = row["order_id"].strip()

    if order_id in seen_order_ids:
        duplicate_count += 1
        continue

    seen_order_ids.add(order_id)

    # Clean order value
    value_text = row["order_value"].strip()
    value_text = value_text.replace("₹", "").replace(",", "").strip()

    reason = ""

    if value_text == "":
        reason = "Blank order value"
    else:
        try:
            order_value = int(value_text)

            if order_value < 0:
                reason = "Negative order value"
            elif order_value > 100000:
                reason = "Order value above 100000"

        except ValueError:
            reason = "Invalid order value"

    # Quarantine invalid order values
    if reason:
        quarantine_row = row.copy()
        quarantine_row["quarantine_reason"] = reason
        quarantine_rows.append(quarantine_row)
        quarantine_reasons[reason] += 1
        continue

    # Standardize text
    city_key = row["city"].strip().lower()
    city = city_mapping.get(city_key, row["city"].strip())

    status = row["status"].strip().lower()
    if status == "canceled":
        status = "cancelled"

    # Standardize dates
    order_date = clean_date(row["order_date"])
    delivery_date = clean_date(row["delivery_date"])

    # Create cleaned record
    cleaned_row = {
        "order_id": order_id,
        "customer_id": row["customer_id"].strip(),
        "store_code": row["store_code"].strip(),
        "city": city,
        "order_date": order_date,
        "order_value": str(order_value),
        "status": status,
        "delivery_date": delivery_date,
        "rating": clean_rating(row["rating"])
    }

    clean_rows.append(cleaned_row)

# Save cleaned dataset
columns = [
    "order_id", "customer_id", "store_code", "city",
    "order_date", "order_value", "status",
    "delivery_date", "rating"
]

with open(CLEAN_FILE, "w", encoding="utf-8", newline="") as file:
    writer = csv.DictWriter(file, fieldnames=columns)
    writer.writeheader()
    writer.writerows(clean_rows)

# Save quarantined records
quarantine_columns = list(raw_rows[0].keys()) + ["quarantine_reason"]

with open(QUARANTINE_FILE, "w", encoding="utf-8", newline="") as file:
    writer = csv.DictWriter(file, fieldnames=quarantine_columns)
    writer.writeheader()
    writer.writerows(quarantine_rows)

# Print cleaning summary
print("DATA CLEANING SUMMARY")
print("=====================")
print("Original rows:", len(raw_rows))
print("Duplicate rows removed:", duplicate_count)
print("Rows quarantined:", len(quarantine_rows))
print("Clean rows:", len(clean_rows))

print("\nQUARANTINE REASONS")
for reason, count in quarantine_reasons.items():
    print(f"{reason}: {count}")

print("\nOUTPUT FILES")
print(CLEAN_FILE)
print(QUARANTINE_FILE)

print("\nVALIDATION")
print("Clean + Quarantined + Duplicates:",
      len(clean_rows) + len(quarantine_rows) + duplicate_count)
print("Original row count:", len(raw_rows))
