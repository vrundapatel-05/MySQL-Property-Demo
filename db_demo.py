import mysql.connector

connection = mysql.connector.connect(
    host="localhost",
    user="root",
    password="your password",
    database="property_demo"
)

if connection.is_connected():
    print("Database connected successfully!")

cursor = connection.cursor()

cursor.execute("SELECT * FROM properties WHERE location = 'Sydney' AND price > 900000")

results = cursor.fetchall()

print("\nAll Available Properties:\n")

for row in results:
    print(row)

cursor.close()
connection.close()
