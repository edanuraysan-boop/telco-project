import pandas as pd
from sqlalchemy import create_engine

username = "SYSTEM"
password = "oracle"
host = "localhost"
port = "1521"
service = "XE"

engine = create_engine(
    f"oracle+oracledb://{username}:{password}@{host}:{port}/?service_name={service}"
)

customers = pd.read_csv("CUSTOMERS.csv")
tariffs = pd.read_csv("TARIFFS.csv")
monthly = pd.read_csv("MONTHLY_STATS.csv")

customers["SIGNUP_DATE"] = pd.to_datetime(
    customers["SIGNUP_DATE"],
    dayfirst=True
)

customers.to_sql("customers", engine, if_exists="append", index=False)
tariffs.to_sql("tariffs", engine, if_exists="append", index=False)
monthly.to_sql("monthly_stats", engine, if_exists="append", index=False)

print("VERILER YUKLENDI")