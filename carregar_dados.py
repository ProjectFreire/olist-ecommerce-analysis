import pandas as pd
import sqlite3
from pathlib import Path

# Caminho do banco
banco = "database.db"

# Pasta onde estão os CSVs
pasta_dados = Path("dados")

# Conexão com SQLite
conn = sqlite3.connect(banco)

arquivos = {
    "customers": "olist_customers_dataset.csv",
    "orders": "olist_orders_dataset.csv",
    "order_items": "olist_order_items_dataset.csv",
    "products": "olist_products_dataset.csv",
    "payments": "olist_order_payments_dataset.csv",
    "reviews": "olist_order_reviews_dataset.csv",
}

for nome_tabela, arquivo_csv in arquivos.items():
    caminho = pasta_dados / arquivo_csv
    df = pd.read_csv(caminho)
    df.to_sql(nome_tabela, conn, if_exists="replace", index=False)
    print(f"Tabela {nome_tabela} carregada com {len(df)} linhas.")

conn.close()

print("Carga finalizada com sucesso.")