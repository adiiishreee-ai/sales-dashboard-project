import pandas as pd
from sqlalchemy import create_engine

# Read CSV
df = pd.read_csv(
    "Sample - Superstore.csv",
    encoding="latin1"
)

# Connect to MySQL
engine = create_engine(
    "mysql+pymysql://root:adishree@localhost/sales_dashboard"
)

# Upload data
df.to_sql(
    name="superstore",
    con=engine,
    if_exists="replace",
    index=False
)

print("Data imported successfully!")
print("Rows imported:", len(df))
