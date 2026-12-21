from database import get_connection
connection = get_connection()
cursor = connection.cursor()
cursor.execute("""
UPDATE reviews 
SET rating = %s
WHERE review_id = %s
""", (4,2))
connection.commit()
print("Review updated successfully!")


cursor.execute("""
UPDATE reviews 
SET rating = %s, review_text = %s
WHERE review_id = %s
 """, (5, "The food was amazing! I will definitely come back.", 1))
connection.commit()
print("update2 successfull!")

cursor.execute("SELECT * FROM reviews ORDER BY rating DESC;")
reviews = cursor.fetchall()
for row in reviews:
    print(row)

cursor.close()
connection.close()
