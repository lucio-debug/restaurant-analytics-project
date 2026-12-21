from database import get_connection

def create_review(customer_name, review_text, rating):
    conn = get_connection()
    cur = conn.cursor()

    query = """INSERT INTO reviews 
    (customer_name, review_text, rating)
    VALUES (%s, %s, %s)"""

    cur.execute(query, (customer_name, review_text, rating))
    conn.commit()
    cur.close()
    print("review added successfully!")

def get_all_reviews():
    conn = get_connection()
    cur = conn.cursor()

    cur.execute("""
    SELECT * FROM reviews
    ORDER BY review_id;
    """)
    reviews = cur.fetchall()
    cur.close()
    conn.close()
    return reviews

def update_review(review_id, new_review, new_rating):
    conn = get_connection()
    cur = conn.cursor()

    query = """UPDATE reviews 
    SET review_text = %s, rating = %s
    WHERE review_id = %s
    """
    cur.execute(query, (new_review, new_rating, review_id)) 
    conn.commit()
    cur.close()
    conn.close()
    print("Review updated successfully!")

# print("crud.py file executed successfully! You can now use the functions defined in this file to perform CRUD operations on the reviews table.")

def delete_review(review_id):
    conn = get_connection()
    cur = conn.cursor()

    query = """DELETE FROM reviews 
    WHERE review_id = %s
    """
    cur.execute(query, (review_id,))
    conn.commit()
    cur.close()
    conn.close()
    print("Review deleted successfully!")

def search_reviews_by_customer(customer_name):
    conn = get_connection()
    cur = conn.cursor()

    query = """SELECT * FROM reviews 
    WHERE customer_name ILIKE %s
    """
    cur.execute(query, (f"%{customer_name}%",))
    reviews = cur.fetchall()
    cur.close()
    conn.close()
    return reviews

def get_total_reviews():
    conn = get_connection()
    cur = conn.cursor()

    query = """SELECT COUNT(*) FROM reviews"""
    cur.execute(query)
    total_reviews = cur.fetchone()[0]
    cur.close()
    conn.close()
    return total_reviews

def get_average_rating():
    conn = get_connection()
    cur = conn.cursor()

    query = """SELECT AVG(rating) FROM reviews"""
    cur.execute(query)
    average_rating = cur.fetchone()[0]
    cur.close()
    conn.close()
    return average_rating

def get_highest_rating():
    conn = get_connection()
    cur = conn.cursor()

    query = """SELECT MAX(rating) FROM reviews"""
    cur.execute(query)
    highest_rating = cur.fetchone()[0]
    cur.close()
    conn.close()
    return highest_rating
def get_lowest_rating():
    conn = get_connection()
    cur = conn.cursor()

    query = """SELECT MIN(rating) FROM reviews"""
    cur.execute(query)
    lowest_rating = cur.fetchone()[0]
    cur.close()
    conn.close()
    return lowest_rating

def get_rating_distribution():
    conn = get_connection()
    cur = conn.cursor()

    query = """SELECT rating, 
    COUNT(*) FROM reviews 
    GROUP BY rating 
    ORDER BY rating"""
    cur.execute(query)
    distribution = cur.fetchall()
    cur.close()
    conn.close()
    return distribution
    
def search_reviews_by_rating(rating):
    conn = get_connection()
    cur = conn.cursor()

    query = """SELECT * FROM reviews 
    WHERE rating = %s
    """
    cur.execute(query, (rating,))
    reviews = cur.fetchall()
    cur.close()
    conn.close()
    return reviews

def search_reviews_by_keyword(keyword):
    conn = get_connection()
    cur = conn.cursor()

    query = """SELECT * FROM reviews 
    WHERE review_text ILIKE %s
    """
    cur.execute(query, (f"%{keyword}%",))
    reviews = cur.fetchall()
    cur.close()
    conn.close()
    return reviews
print(f"Crud is active")




