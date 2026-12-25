import sqlite3

# Connect to the project database
connection = sqlite3.connect("ops.db")
cursor = connection.cursor()

print("DATABASE CHECK")
print("================")

# Check available tables
cursor.execute("""
    SELECT name
    FROM sqlite_master
    WHERE type = 'table'
""")

tables = cursor.fetchall()

print("\nTables available:")
for table in tables:
    print("-", table[0])

# Check row counts
print("\nRecord counts:")

for table_name in ["stores", "customers", "orders"]:
    cursor.execute(f"SELECT COUNT(*) FROM {table_name}")
    count = cursor.fetchone()[0]
    print(f"{table_name}: {count}")

# Check orders table columns
print("\nOrders table columns:")
cursor.execute("PRAGMA table_info(orders)")

for column in cursor.fetchall():
    print("-", column[1])

connection.close()