
import csv
import os

file_path = "orders_raw.csv"

with open(file_path, "r", encoding="utf-8") as file:
    reader = csv.DictReader(file)
    rows = list(reader)

print("DATASET INSPECTION")
print("------------------")

print("Total rows:", len(rows))
print("Total columns:", len(rows[0]))
print("Column names:", list(rows[0].keys()))

print("\nFirst 5 records:")
for row in rows[:5]:
    print(row)

print("\nFile size:", round(os.path.getsize(file_path) / 1024, 2), "KB")
