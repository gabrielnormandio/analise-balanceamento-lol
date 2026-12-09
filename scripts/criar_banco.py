import sqlite3
import glob
import os
import pandas as pd

conexao = sqlite3.connect('lol_database.db')

for arquivo in glob.glob('*.csv'):
    nome_tabela = os.path.splitext(os.path.basename(arquivo))[0]
    print(f'Importando {nome_tabela}...')

    df = pd.read_csv(arquivo)
    df.to_sql(nome_tabela, conexao, if_exists='replace', index=False)

conexao.close()
print('Banco de dados lol_database.db criado com sucesso.')
