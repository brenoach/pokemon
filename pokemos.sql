CREATE DATABASE pokemons;
USE pokemons;


CREATE TABLE pokemon(
idPokemon int AUTO_INCREMENT Primary Key,
nomePokemon varchar(50) NOT NULL UNIQUE,
vida INT NOT NULL ,
ataque INT NOT NULL,
defesa INT NOT NULL,
valocidade INT NOT NULL,

CHECK (vida BETWEEN 1 AND 255),
CHECK (ataque BETWEEN 1 AND 255),
CHECK (defesa BETWEEN 1 AND 255)
);


CREATE TABLE LocaisBatalha(
idlocal INT auto_increment PRIMARY KEY,
nomeLocal VARCHAR(50),
regiao VARCHAR(50),
ambiente VARCHAR(50),
internoExterno BIT NOT null
);
ALTER TABLE pokemon RENAME TO pokemons;

Select * FROM pokemons;

SHOW database


SELECT * From pokemons;

CREATE TABLE batalhas (
idLocal INT AUTO_INCREMENT PRIMARY KEY,
nomeLocal INT NOT NULL,
idPokemonAtacante INT NOT NULL,
idPokemonDefenson INT NOT NULL,
dataHora DATETIME NOT NULL,
climaBatalha VARCHAR(50) NOT NULL

Fk_local_batalha FOREIGN KEY (idlocal) REFERENCES Locaisbatalha(idLocal),
Fk_idPokemonAtacante FOREIGN KEY (idPokemonAtacante) REFERENCES Pokemons(idPokemons),
FK_idPokemonDefensor FOREIGN KEY (idPokemonDefenson) REFERENCES Pokemons(idPokemons),
FK_idPokemonVencedor FOREIGN KEY (idPokemonVencedor) REFERENCES Pokemons(idPokemons)

);

ALTER TABLE pokemons
CHANGE column id idPokemon INT AUTO_INCREMENT;

ALTER TABLE pokemons
CHANGE COLUMN nomePokemon nome Pokemon VARCHAR(50) UNIQUE NOT NULL;



SELECT 
    p.nome AS vencedor,
    COUNT(*) AS total_vitorias
FROM batalhas b
JOIN pokemons p ON p.idPokemon = b.idPokemonVencedor
GROUP BY p.nome
ORDER BY total_vitorias DESC;

DESCRIBE pokemons;


-- Criação da Tabela Pokemons com as restrições de atributos (1 a 255)
CREATE TABLE Pokemons (
    idPokemon INT PRIMARY KEY,
    nome VARCHAR(50) UNIQUE, -- Nome único
    vida INT CHECK (vida >= 1 AND vida <= 255),
    ataque INT CHECK (ataque >= 1 AND ataque <= 255),
    defesa INT CHECK (defesa >= 1 AND defesa <= 255),
    velocidade INT
);

-- Criação da Tabela LocaisBatalha
CREATE TABLE LocaisBatalha (
    idLocal INT PRIMARY KEY,
    nomeLocal VARCHAR(50),
    regiao VARCHAR(50),
    ambiente VARCHAR(50),
    internoExterno BIT -- 1 para Interno, 0 para Externo
);

-- Criação da Tabela Batalhas com a regra do Atacante != Defensor
CREATE TABLE Batalhas (
    idBatalha INT PRIMARY KEY,
    idLocal INT,
    idPokemonAtacante INT,
    idPokemonDefensor INT,
    idPokemonVencedor INT,
    dataHora DATETIME,
    climaBatalha VARCHAR(50),
    
    FOREIGN KEY (idLocal) REFERENCES LocaisBatalha(idLocal),
    FOREIGN KEY (idPokemonAtacante) REFERENCES Pokemons(idPokemon),
    FOREIGN KEY (idPokemonDefensor) REFERENCES Pokemons(idPokemon),
    FOREIGN KEY (idPokemonVencedor) REFERENCES Pokemons(idPokemon),

    -- REGRA IMPORTANTE: Garante que atacante não é o mesmo que defensor
    CONSTRAINT chk_oponentes_diferentes CHECK (idPokemonAtacante <> idPokemonDefensor),

    -- REGRA IMPORTANTE: Garante que o vencedor é um dos participantes
    CONSTRAINT chk_vencedor_valido CHECK (idPokemonVencedor = idPokemonAtacante OR idPokemonVencedor = idPokemonDefensor)
);


INSERT INTO Pokemons (idPokemon, nome, vida, ataque, defesa, velocidade) VALUES
(1, 'Pikachu', 35, 55, 40, 90),
(2, 'Onix', 35, 45, 160, 70),
(3, 'Charizard', 78, 84, 78, 100),
(4, 'Bulbasaur', 45, 49, 49, 45),
(5, 'Squirtle', 44, 48, 65, 43),
(6, 'Gengar', 60, 65, 60, 110),
(7, 'Machamp', 90, 130, 80, 55),
(8, 'Eevee', 55, 55, 50, 55),
(9, 'Snorlax', 160, 110, 65, 30),
(10, 'Mewtwo', 106, 110, 90, 130);

INSERT INTO LocaisBatalha (idLocal, nomeLocal, regiao, ambiente, internoExterno) VALUES
(1, 'Pewter City Gym', 'Kanto', 'Ginásio', 1),
(2, 'Viridian Forest', 'Kanto', 'Floresta', 0),
(3, 'Cerulean Cave', 'Kanto', 'Caverna', 1),
(4, 'Indigo Plateau', 'Kanto', 'Estádio', 1),
(5, 'Mt. Moon', 'Kanto', 'Montanha', 0);

INSERT INTO Batalhas (idBatalha, idLocal, idPokemonAtacante, idPokemonDefensor, idPokemonVencedor, dataHora, climaBatalha) VALUES
-- Batalhas Ensolaradas (2x)
(1, 2, 4, 5, 4, '2023-10-01 10:00:00', 'Ensolarado'),
(2, 5, 3, 7, 3, '2023-10-01 12:30:00', 'Ensolarado'),

-- Batalhas Chuvosas com Pikachu (2x)
(3, 2, 1, 6, 6, '2023-10-02 15:00:00', 'Chuvoso'), -- Pikachu atacando
(4, 5, 2, 1, 1, '2023-10-03 16:00:00', 'Chuvoso'), -- Pikachu defendendo

-- Batalha Chuvosa extra (1x)
(5, 3, 5, 8, 5, '2023-10-04 09:00:00', 'Chuvoso'),

-- Outras Batalhas (Nublado, Normal, etc.)
(6, 1, 2, 3, 3, '2023-10-05 11:00:00', 'Normal'),
(7, 4, 9, 10, 10, '2023-10-06 20:00:00', 'Normal'),
(8, 1, 7, 8, 7, '2023-10-07 14:00:00', 'Nublado'),
(9, 3, 10, 6, 10, '2023-10-08 18:00:00', 'Tempestade de Areia'),
(10, 2, 4, 9, 9, '2023-10-09 13:00:00', 'Normal');

UPDATE Pokemons
SET velocidade = velocidade + 10
WHERE nome = 'Pikachu';

UPDATE Pokemons
SET ataque = ataque - 20;

SELECT 
    b.idBatalha, 
    p1.nome AS Atacante, 
    p2.nome AS Defensor, 
    b.dataHora, 
    b.climaBatalha
FROM Batalhas b
JOIN Pokemons p1 ON b.idPokemonAtacante = p1.idPokemon
JOIN Pokemons p2 ON b.idPokemonDefensor = p2.idPokemon
WHERE b.climaBatalha = 'Ensolarado';

SELECT 
    b.idBatalha, 
    p1.nome AS Atacante, 
    p2.nome AS Defensor, 
    pv.nome AS Vencedor,
    b.climaBatalha
FROM Batalhas b
JOIN Pokemons p1 ON b.idPokemonAtacante = p1.idPokemon
JOIN Pokemons p2 ON b.idPokemonDefensor = p2.idPokemon
JOIN Pokemons pv ON b.idPokemonVencedor = pv.idPokemon
WHERE b.climaBatalha = 'Chuvoso'
  AND (p1.nome = 'Pikachu' OR p2.nome = 'Pikachu');