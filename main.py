
import os
import pandas as pd
from sqlalchemy import create_engine
from sqlalchemy.engine import URL

# Acquisizione del dataset
df = pd.read_csv(
    "https://raw.githubusercontent.com/Profession-AI/progetti-sql/refs/heads/main/Estrai%20indicatori%20chiave%20dal%20database%20di%20una%20piattaforma%20di%20trading%20con%20SQL/1000_Stock_Transactions.csv"
)

# Esplorazione e controllo della qualità dei dati
print(df.head())
df.info()
print(df.isna().sum())
print(df.duplicated().sum())

# Configurazione della connessione MySQL
connection_url = URL.create(
    drivername="mysql+pymysql",
    username=os.environ["DB_USER"],
    password=os.environ["DB_PASSWORD"],
    host="localhost",
    port=3306,
    database="progetto_trading"
)

engine = create_engine(connection_url)

# Caricamento dei dati nel database
df.to_sql(
    name="transazioni",
    con=engine,
    if_exists="replace",
    index=False
)

print("Importazione completata")

# Controllo del numero di record importati
controllo = pd.read_sql(
    "SELECT COUNT(*) AS totale_righe FROM transazioni",
    con=engine
)

print(controllo)

engine.dispose()
