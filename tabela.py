import csv
import sqlite3

con = sqlite3.connect("radar.db")

with open("criacao_tabela.sql", encoding="utf-8") as f:
    con.executescript(f.read())

rotas = {}  # (origem, destino) -> id_rota
voos = {}   # (id_rota, companhia, num_voo) -> id_voo

with open("precos-ficticios.csv", encoding="utf-8-sig", newline="") as f:
    for linha in csv.DictReader(f):
        chave_rota = (linha["origem"], linha["destino"])
        if chave_rota not in rotas:
            rotas[chave_rota] = con.execute(
                "INSERT INTO rotas (origem, destino) VALUES (?, ?)", chave_rota
            ).lastrowid
        id_rota = rotas[chave_rota]

        chave_voo = (id_rota, linha["companhia"], linha["numero_voo"])
        if chave_voo not in voos:
            voos[chave_voo] = con.execute(
                "INSERT INTO voos (id_rota, companhia, num_voo) VALUES (?, ?, ?)", chave_voo
            ).lastrowid

        con.execute(
            "INSERT INTO precos (id_voo, preco, data) VALUES (?, ?, ?)",
            (voos[chave_voo], float(linha["preco"]), linha["data"]),
        )

con.commit()
con.close()
