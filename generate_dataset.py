import random
from datetime import datetime, timedelta
import csv
import logging


customer_names = [
    "Alice Johnson", "Bob Smith", "Charlie Brown", "David Wilson", "Eva Martinez",
    "Frank Thomas", "Grace Lee", "Hannah White", "Ian Harris", "Jackie Lewis",
    "Karen Young", "Liam King", "Mia Scott", "Noah Green", "Olivia Adams",
    "Paul Baker", "Quinn Nelson", "Rachel Carter", "Samuel Mitchell", "Tina Perez"
]

meal_types = ["Burger", "Pizza", "Pasta", "Salad", "Shawarma", "Grilled fish", "Jollof Rice", "Sandwich", "Soup", "Chicken"]

restaurant_locations = ["Owerri", "Lagos", "Abuja", "Port Harcourt", "Kano", "Ibadan", "Enugu", "Benin City", "Kaduna", "Jos"]

delivery_types = ["Dine-in", "pick_up", "Delivery"]

reviewed_on = ["Google", "Facebook", "Instagram", "Twitter", "Restaurant App", "TripAdvisor"]

food_quality = ["Was excellent", "Was amazing", "Was fresh", "Was above average", "Was cooked perfectly", "Was hot and tasty", "Was cold and bland", "Was worth every naira", "Exceeded my expectations"]
service_quality = ["The staff were friendly", "Customer service was excellent", "The waiter was attentive", "The staff were polite", "The service was excellent", "The staff were professional", "The service was prompt", "The staff were helpful", "The staff were courteous"]
closing_positive = ["I will definitely come back", "I would recommend this place to my friends", "I had a great experience", "I will be returning soon", "I will tell my family about this place", "Five stars from me"]

food_negative = ["The food was cold", "The food was undercooked", "The food was overcooked", "The food was bland", "The food was not fresh", "The food was not worth the price", "The food was disappointing", "The food was not up to my expectations"]
service_negative = ["The staff were rude", "Customer service was poor", "The waiter was inattentive", "The staff were unhelpful", "The service was slow", "The staff were unprofessional", "The service was unsatisfactory", "The staff were discourteous"]
closing_negative = ["I will not be coming back", "I would not recommend this place to anyone", "I had a terrible experience", "I will be leaving a negative review", "I will tell my friends to avoid this place", "One star from me"]
 
positive_ratings = [4, 5]
negative_ratings = [1, 2]
neutral_ratings = [3]

meal_prices = {
    "Burger": (3500, 5500),
    "Pizza": (4000, 8000),
    "Pasta": (3000, 6000),
    "Salad": (2000, 4000),
    "Shawarma": (2500, 4500),
    "Grilled fish": (5000, 8000),
    "Jollof Rice": (3500, 6500),
    "Sandwich": (1500, 3500),
    "Soup": (2000, 4000),
    "Chicken": (4000, 7000)
}


def generate_review(rating, meal_type):
    if rating in positive_ratings:
       food = random.choice(food_quality)
       service = random.choice(service_quality)
       closing = random.choice(closing_positive)

    elif rating in negative_ratings:
        food = random.choice(food_negative)
        service = random.choice(service_negative)
        closing = random.choice(closing_negative)
    else:
       food = "was okay but could be improved"
       service = "the service was average"
       closing = "It was an accepetable experience"
    review = f"the {meal_type.lower()} {food}. {service}. {closing}"
    return review

print(generate_review(5, "Burger"))
print(generate_review(1, "Pizza"))

def generate_record(review_id):
    customer = random.choices(
        population=customer_names,
        weights=[30, 25, 20, 15, 10] + [5] * (len(customer_names) - 5),
        k=1
    )[0]
    meal = random.choice(meal_types)
    rating = random.choices(
        population=[1,2,3,4,5],
        weights=[5, 10, 15, 30, 40],
        k=1
    )[0]
    location = random.choice(restaurant_locations)
    delivery = random.choice(delivery_types)
    platform = random.choice(reviewed_on)
    review = generate_review(rating, meal)
    minimum_price, maximum_price = meal_prices[meal]
    meal_amount = round(random.uniform(minimum_price, maximum_price), 2)
    number_ordered = random.randint(1, 15)
    sum_meal_ordered = meal_amount * number_ordered
    days_ago = random.randint(0, 365)
    review_date = (
        datetime.now() - timedelta(days=days_ago)
        ).strftime("%Y-%m-%d")

    record = [
        review_id,
        customer,
        review,
        rating,
        review_date,
        meal,
        meal_amount,
        number_ordered,
        sum_meal_ordered,
        location,
        delivery,
        platform
    ]
    return record
dataset =[]
for review_id in range(1, 1001):
    record = generate_record(review_id)
    dataset.append(record)
print(f"Generated {len(dataset)} reviews")
print(dataset[0])

with open("restaurant_reviews.csv", "w", newline="", encoding="utf-8") as file: 
    writer = csv.writer(file)
    writer.writerow([
        "review_id", "customer_name", "review_text", "rating", "review_date", "meal_type",
         "meal_amount", "number_ordered","sum_meal_ordered", "restaurant_location",
        "delivery_type", "reviewed_on"
    ])
    writer.writerows(dataset)
    print("restaurant_reviews.csv created successfully")

    logging.basicConfig(
        level=logging.INFO,
        format="%(asctime)s - %(levelname)s - %(message)s"
    )
   
    try:
         logging.info("CSV created successfully")
    except Exception as error:
        logging.error(f"Error creating CSV: {error}")