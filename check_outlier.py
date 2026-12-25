
import csv

with open("data/orders_clean.csv", "r", encoding="utf-8") as file:
    rows = list(csv.DictReader(file))

for row in rows:
    if int(row["order_value"]) > 10000:
        print("Unusually high-value order:")
        print(row)
