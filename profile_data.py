
import csv
from collections import Counter

with open("orders_raw.csv", "r", encoding="utf-8") as file:
    reader = csv.DictReader(file)
    rows = list(reader)

print("DATA QUALITY REPORT")
print("===================")

# 1. Missing values
print("\n1. MISSING VALUES")
for column in rows[0].keys():
    missing = sum(1 for row in rows if not row[column].strip())
    print(f"{column}: {missing}")

# 2. Unique order statuses
print("\n2. ORDER STATUSES")
statuses = Counter(row["status"].strip().lower() for row in rows)
print(statuses)

# 3. Date formats
print("\n3. ORDER DATE FORMATS")
date_formats = Counter(
    "YYYY-MM-DD" if "-" in row["order_date"] and len(row["order_date"].split("-")[0]) == 4
    else "DD-Mon-YYYY"
    for row in rows if row["order_date"].strip()
)
print(date_formats)

# 4. Order value formats
print("\n4. ORDER VALUE EXAMPLES")
for value in sorted(set(row["order_value"] for row in rows))[:15]:
    print(repr(value))

# 5. Duplicate order IDs
print("\n5. DUPLICATE ORDER IDs")
order_ids = [row["order_id"] for row in rows]
duplicates = len(order_ids) - len(set(order_ids))
print("Duplicate order IDs:", duplicates)
