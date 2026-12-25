import sqlite3

SQL_FILE = "sql/12_high_spender_summary.sql"

with open(SQL_FILE, "r", encoding="utf-8") as file:
    query = file.read().strip()

print("Executing:", SQL_FILE)

connection = sqlite3.connect("ops.db")
cursor = connection.cursor()

try:
    cursor.execute(query)

    if cursor.description is None:
        print("This SQL statement did not return a result table.")
    else:
        columns = [description[0] for description in cursor.description]
        print("\n" + " | ".join(columns))
        print("-" * 100)

        for row in cursor.fetchall():
            print(" | ".join(str(value) for value in row))

except sqlite3.Error as error:
    print("SQL ERROR:", error)

finally:
    connection.close()