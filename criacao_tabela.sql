PRAGMA foreigns_key = ON;

CREATE TABLE IF NOT EXISTS rotas (
    id_rota INTEGER PRIMARY KEY AUTOINCREMENT,
    origem TEXT NOT NULL, 
    destino TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS voos (
    id_voo INTEGER PRIMARY KEY AUTOINCREMENT,
    id_rota INTEGER NOT NULL,
    num_voo INTEGER NOT NULL,
    companhia TEXT NOT NULL, 
    FOREIGN KEY (id_rota) REFERENCES rotas (id_rota)
);

CREATE TABLE IF NOT EXISTS precos (
    id_preco INTEGER PRIMARY KEY AUTOINCREMENT,
    id_voo INTEGER NOT NULL,
    preco INTEGER NOT NULL, 
    data TEXT NOT NULL,
    FOREIGN KEY (id_voo) REFERENCES voos (id_voo)
);