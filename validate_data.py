
import csv
from collections import Counter
from datetime import datetime

with open("data/orders_clean.csv", "r", encoding="utf-8") as file:
    rows = list(csv.DictReader(file))

print("CLEAN DATA VALIDATION")
print("=====================")

print("Total clean rows:", len(rows))

# Check duplicate order IDs
ids = [row["order_id"] for row in rows]
print("Duplicate order IDs:", len(ids) - len(set(ids)))

# Check order values
values = [int(row["order_value"]) for row in rows]
print("Minimum order value:", min(values))
print("Maximum order value:", max(values))

# Check statuses
print("Order statuses:", Counter(row["status"] for row in rows))

# Check date format
invalid_dates = 0
for row in rows:
    try:
        datetime.strptime(row["order_date"], "%Y-%m-%d")
        if row["delivery_date"]:
            datetime.strptime(row["delivery_date"], "%Y-%m-%d")
    except ValueError:
        invalid_dates += 1

print("Invalid dates:", invalid_dates)

# Check cities
print("Cities:", sorted(set(row["city"] for row in rows)))

# Check missing values
print("\nMISSING VALUES AFTER CLEANING")
for column in rows[0]:
    missing = sum(1 for row in rows if not row[column].strip())
    print(column + ":", missing)

# Check invalid ratings
invalid_ratings = sum(
    1 for row in rows
    if row["rating"] and row["rating"] not in ["1", "2", "3", "4", "5"]
)
print("\nInvalid ratings:", invalid_ratings)
