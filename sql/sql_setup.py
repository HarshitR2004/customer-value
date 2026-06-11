import sqlite3
import pandas as pd

df = pd.read_csv("data/customer_data_with_features.csv")

conn = sqlite3.connect("customers.db")

df.to_sql(
    "customers",
    conn,
    if_exists="replace",
    index=False
)