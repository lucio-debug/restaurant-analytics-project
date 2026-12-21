from database import get_connection

def create_restaurant_reviews_table():
    conn = get_connection()
    cur = conn.cursor()

    query = """CREATE TABLE restaurant_reviews (
    review_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    review_text TEXT NOT NULL,
    rating INTEGER NOT NULL,
    review_date DATE NOT NULL,
    meal_type VARCHAR(50),
    order_amount DECIMAL(10, 2),
    number_ordered INTEGER,
    lifetime_spend DECIMAL(10, 2),
    restaurant_location VARCHAR(100),
    delivery_type VARCHAR(20),
    reviewed_on VARCHAR(50)
    )"""
    cur.execute(query)
    conn.commit()
    cur.close()
    conn.close()
print("restaurant_reviews table created successfully!")