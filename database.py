import os 
from dotenv import load_dotenv
import psycopg2
load_dotenv()
password = os.getenv("DB_PASSWORD")
host =  os.getenv("DB_HOST")
database = os.getenv("DB_NAME")
user = os.getenv("DB_USER")
def get_connection():
    return psycopg2.connect(
      host = host,                
      database=database,
      user=user,
      password=password,
      port="5433"
    )
