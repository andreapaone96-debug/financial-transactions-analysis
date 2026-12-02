import pandas as pd
from sqlalchemy import create_engine

df = pd.read_csv('https://raw.githubusercontent.com/Profession-AI/progetti-sql/refs/heads/main/Estrai%20indicatori%20chiave%20dal%20database%20di%20una%20piattaforma%20di%20trading%20con%20SQL/1000_Stock_Transactions.csv')

print(df.head())
print(df.info())
print(df.isna().sum())
print(df.duplicated().sum())

engine = create_engine(
    'mysql+pymysql://root:@localhost:3306/progetto_trading'
)

df.to_sql(
    name="transazioni",
    con=engine,
    if_exists="replace",
    index=False
)

print('importazione completata')

print('-----------------------------')

controllo = pd.read_sql(
    "SELECT COUNT(*) AS totale_righe FROM transazioni",
    con=engine
)

print(controllo)