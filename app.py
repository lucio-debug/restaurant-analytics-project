from crud import (
    get_connection,
    create_review,
    get_all_reviews,
    update_review,
    delete_review,
    search_reviews_by_customer,
    get_total_reviews,
    get_average_rating,
    get_highest_rating,
    get_lowest_rating,
    get_rating_distribution,
    search_reviews_by_rating,
    search_reviews_by_keyword
)

def get_valid_rating():
    while True:
        try:
            rating = int(input("Enter rating (1-5): "))
            if 1 <= rating <= 5:
                return rating
            else:
                print("Rating must be between 1 and 5. Please try again.")
        except ValueError:
            print("Invalid input. Please enter a number between 1 and 5.")

def get_valid_review_id():
    while True:
        try:
            review_id = int(input("Enter review ID: "))
            if review_id > 0:
                return review_id
            else:
                print("Review ID must be a positive integer. Please try again.")
        except ValueError:
            print("Invalid input. Please enter a positive integer for the review ID.")

def get_valid_menu_choice():
    while True:
        choice = input("Choose an option (1-9): ")
        if choice in ['1', '2', '3', '4', '5', '6', '7', '8', '9']:
            return choice
        else:
            print("Invalid choice. Please enter a number between 1 and 9.")

def get_non_empty_input(prompt):
    while True:
        user_input = input(prompt).strip()
        if user_input:
            return user_input
        print("This field cannot be empty.")

def create_review(customer_name, review_text, rating):
    conn = None
    try:
        conn = get_connection()
        cur = conn.cursor()

        query = """INSERT INTO reviews 
        (customer_name, review_text, rating)
        VALUES (%s, %s, %s)"""

        cur.execute(query, (customer_name, review_text, rating))
        conn.commit()
        print("Review added successfully!")
    except Exception as e:
        print(f"Error occurred while adding review: {e}")
    finally:
        if conn:
            cur.close()
            conn.close()



def menu():

    while True: 
        print("\n===== Welcome to the Restaurant Review Management System! =====")
        print("1. Create a new review")
        print("2. Read all reviews")
        print("3. Update a review")
        print("4. Delete a review")
        print("5. Search reviews by customer")
        print("6. statistics")
        print("7. Search reviews by rating")
        print("8. Search reviews by keyword")
        print("9. Exit")

        choice = get_valid_menu_choice()
        if choice == '1':
            customer = get_non_empty_input("Enter customer name: ")
            review = get_non_empty_input("Enter review text: ")
            rating = get_valid_rating()
            create_review(customer, review, rating)
        elif choice == '2':
            reviews = get_all_reviews()
            print("\n===== All Reviews =====\n")
            for review in reviews:
               review_id, customer_name, review_text, rating, review_date = review
               print(f"Review ID     : {review_id}")
               print(f"Customer      : {customer_name}")
               print(f"Review        : {review_text}")
               print(f"Rating        : {rating}")
               print(f"Date          : {review_date}")
               print("-" * 40)
        elif choice == '3':
            review_id = get_valid_review_id()
            new_review = get_non_empty_input("Enter the new review text: ")
            new_rating = get_valid_rating()
            update_review(review_id, new_review, new_rating)
        elif choice == '4':
            review_id = get_valid_review_id()
            delete_review(review_id)
        elif choice == '5':
            customer_name = get_non_empty_input("Enter the customer name to search for: ")
            reviews = search_reviews_by_customer(customer_name)
            if reviews:
                for review in reviews:
                    review_id, customer_name, review_text, rating, review_date = review
                    print(f"\nReview ID     : {review_id}")
                    print(f"Customer      : {customer_name}")
                    print(f"Review        : {review_text}")
                    print(f"Rating        : {rating}")
                    print(f"Date          : {review_date}")
                    print("-" * 40)
                else:
                    print("No Reviews found")
        elif choice == '6':
           total_reviews = get_total_reviews()
           average_rating = get_average_rating()
           highest_rating = get_highest_rating()
           lowest_rating = get_lowest_rating()
           rating_distribution = get_rating_distribution()

           print("\n" + "=" * 50)
           print("       RESTAURANT ANALYTICS DASHBOARD")
           print("=" * 50)
           print(f"📊 Total Reviews: {total_reviews}")
           print(f"⭐ Average Rating: {average_rating:.2f}")
           print(f"📈 Highest Rating: {highest_rating}")
           print(f"📉 Lowest Rating: {lowest_rating}")
           print("\nRating Distribution:")
           print("-" * 50)
           for rating, count in rating_distribution:
             print(f"  {rating} ⭐: {count} review(s)")
        elif choice == '7':
            rating = get_valid_rating()
            reviews = search_reviews_by_rating(rating)
            if reviews:
                print(f"\nReviews with rating {rating}:")
                for review in reviews:
                    review_id, customer_name, review_text, rating, review_date = review
                    print(f"\nReview ID     : {review_id}")
                    print(f"Customer      : {customer_name}")
                    print(f"Review        : {review_text}")
                    print(f"Rating        : {rating}")
                    print(f"Date          : {review_date}")
                    print("-" * 40)
            else:
                print("No reviews found with the specified rating.")
        elif choice == '8':
            keyword = get_non_empty_input("Enter a keyword to search for in reviews: ")
            reviews = search_reviews_by_keyword(keyword)
            if reviews:
                print(f"\nReviews containing '{keyword}':")
                for review in reviews:
                    review_id, customer_name, review_text, rating, review_date = review
                    print(f"\nReview ID     : {review_id}")
                    print(f"Customer      : {customer_name}")
                    print(f"Review        : {review_text}")
                    print(f"Rating        : {rating}")
                    print(f"Date          : {review_date}")
                    print("-" * 40)
            else:
                print("No reviews found containing the specified keyword.")
        elif choice == '9':
            print("Exiting the application. Goodbye!")
            break
        else:
            print("Invalid choice. Please try again.")

if __name__ == "__main__":
    while True:
        menu()


