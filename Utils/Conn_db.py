# %%
import os
import math
import pyodbc
import datetime
import sqlalchemy
from sqlalchemy import create_engine
import pandas as pd
from math import floor

# %%
#arquivo_origem = 'C:\\Users\\Lucas\\Documents\\Teste_Einstein\\Bases\\PNAD_COVID_112020\\PNAD_COVID_112020.csv'

def carregar_dataframe(arquivo_origem):
    df = f'{arquivo_origem}'
    
    df_tabela = pd.read_csv(df)
    
    return df_tabela

#df_tabela = carregar_dataframe(arquivo_origem)

# %%
sql_driver = 'ODBC+Driver+17+for+SQL+Server'
srv = 'DESKTOP-CRDSC57\SQLEXPRESS'
db = 'Lucas'
usr = ''
pwd = ''

def etl_to_sql(df_tabela, tabela_destino):

    engine = create_engine(f"mssql+pyodbc://{srv}/{db}?driver={sql_driver}&trusted_connection=yes")

    print("importando tabela")

    with engine.begin() as conn:
        df_tabela.to_sql(tabela_destino
            ,con=conn
            ,if_exists= 'replace'
            ,schema="dbo"
            )

# %%
def carregar_dim_sql():
    arquivo_origem = ("C:\\Users\\Lucas\\Documents\\Teste_Einstein\\Bases\\")
    lista_de_dim = ["DIM_A004.xlsx","DIM_A005.xlsx","DIM_A006.xlsx","DIM_B002.xlsx","DIM_B0011.xlsx","DIM_B0012.xlsx","DIM_B0013.xlsx","DIM_B0014.xlsx","DIM_B0015.xlsx","DIM_B0016.xlsx","DIM_B0017.xlsx","DIM_B0018.xlsx","DIM_B0019.xlsx","DIM_B0031.xlsx","DIM_B00110.xlsx","DIM_B00111.xlsx","DIM_B00112.xlsx","DIM_B00113.xlsx","DIM_C007B.xlsx","DIM_C007C.xlsx","DIM_C007D.xlsx","DIM_CAPITAL.xlsx","DIM_RM_RIDE.xlsx","DIM_UF.xlsx","DIM_V1022.xlsx","DIM_V1023.xlsx"]

    # Configuracao da engine de conexao
    sql_driver = "ODBC Driver 17 for SQL Server"
    srv = r"DESKTOP-CRDSC57\SQLEXPRESS"
    db = "Lucas"
    usr = ''
    pwd = ''

    # Usando raw string por causa da barra invertida no nome do servidor
    engine = create_engine(f"mssql+pyodbc://{srv}/{db}?driver={sql_driver}&trusted_connection=yes")

    for arquivo in lista_de_dim:
        # Junta o caminho da pasta com o nome do arquivo atual
        caminho_completo = os.path.join(arquivo_origem, arquivo)

        # Carrega o Excel atual para o DataFrame
        df_tabela = pd.read_excel(caminho_completo)

        # Define o nome da tabela de destino
        tabela_destino = arquivo.replace(".xlsx", "")

        print(f"Importando tabela: {tabela_destino}...")

        # Grava no SQL Server
        with engine.begin() as conn:
            df_tabela.to_sql(
                name=tabela_destino,
                con=conn,
                if_exists="replace",
                schema="dbo",
                index=False, 
            )

    print("Todas as tabelas foram importadas com sucesso!")

#Executa a funcao
#carregar_dim_sql()


