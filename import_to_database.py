import csv
from database import get_connection
import logging

logging.basicConfig(level=logging.INFO)

def import_reviews_from_csv(csv_file):
    conn = get_connection()
    cursor = conn.cursor()

    query = """INSERT INTO restaurant_reviews (
          review_id, customer_name, review_text, rating, review_date, meal_type, meal_amount, 
          number_ordered, sum_meal_ordered, restaurant_location, delivery_type, 
          reviewed_on) VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s)"""
                        

    with open(csv_file, "r", encoding="utf-8") as file:
        reader = csv.reader(file)
        next(reader)  # Skip header row
        for row in reader:
            if len(row) == 12:
                cursor.execute(
                    query,
                    row
                )
            else:
                logging.warning(f"Skipping malformed row : {row}")

    conn.commit()
    cursor.close()
    conn.close()
    logging.info("Data imported successfully from restaurant_reviews.csv")

if __name__ == "__main__":
    import_reviews_from_csv("restaurant_reviews.csv")


