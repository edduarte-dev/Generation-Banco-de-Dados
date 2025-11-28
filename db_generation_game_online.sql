-- ====================================--
	-- db_generation_game_online --
-- ====================================--

-- Criação do Banco de Dados --
CREATE DATABASE 
	db_generation_game_online;
USE 
	db_generation_game_online;

-- Criação Tabela de Classes --
CREATE TABLE tb_classes (
    id_classe INT AUTO_INCREMENT PRIMARY KEY,
    tipo_classe VARCHAR(50) NOT NULL,
    poder_base INT NOT NULL,
    descricao VARCHAR(255)
);

INSERT INTO tb_classes (tipo_classe, poder_base, descricao) 
VALUES
	('Elfo', 70, 'Ágil, excelente com arcos e percepção elevada'),
	('Anão', 80, 'Forte, resistente e habilidoso com machados'),
	('Humano', 60, 'Versátil, equilibrado e adaptável a qualquer função'),
	('Mago', 90, 'Usuário de magia, poderoso, porém fisicamente fraco'),
	('Hobbit', 40, 'Pequeno, sorrateiro e difícil de detectar'),
	('Orc', 75, 'Brutal, agressivo e focado em ataque físico'),
	('Troll', 95, 'Gigante, extremamente forte e resistente'),
	('Balrog', 120, 'Ser demoníaco de fogo e sombras, extremamente poderoso');
    
    SELECT * FROM tb_classes;
    
    -- Criação da Tabela de Personagens --
    CREATE TABLE tb_personagens (
    id_personagem INT AUTO_INCREMENT PRIMARY KEY,
    nome_personagem VARCHAR(100) NOT NULL,
    nivel INT NOT NULL,
    poder_ataque INT NOT NULL,
    poder_defesa INT NOT NULL,
    id_classe INT NOT NULL,
    FOREIGN KEY (id_classe) REFERENCES tb_classes(id_classe)
);
INSERT INTO tb_personagens (nome_personagem, nivel, poder_ataque, poder_defesa, id_classe) 
VALUES
	-- ============================ --
			   -- ELFOS --
	-- ============================ --
('Legolas', 45, 3200, 1800, 1),
('Thranduil', 50, 2800, 2000, 1),
('Celeborn', 40, 2600, 1750, 1),

-- ============================ --
		  -- ANÕES --
-- ============================ --
('Gimli', 42, 3000, 2300, 2),
('Dwalin', 38, 2700, 2100, 2),
('Balin', 35, 2200, 1900, 2),

-- ============================ --
		  -- HUMANOS --
-- ============================ --
('Aragorn', 50, 3100, 1950, 3),
('Boromir', 44, 2600, 1650, 3),
('Éomer', 40, 2400, 1500, 3),

-- ============================ --
			-- MAGOS --
-- ============================ --
('Gandalf', 60, 5000, 2500, 4),
('Saruman', 58, 4700, 2300, 4),
('Radagast', 45, 2200, 1800, 4),

-- ============================ --
		  -- HOBBITS --
-- ============================ --
('Frodo', 30, 500, 700, 5),
('Samwise', 32, 600, 800, 5),

-- ============================ --
			-- ORCS --
-- ============================ --
('Azog', 37, 2800, 1600, 6),
('Gorbag', 28, 1500, 1000, 6),

-- ============================ --
			-- TROLL --
-- ============================ --
('Troll das Montanhas', 55, 3500, 2000, 7),

-- ============================ --
		-- BALROG --
-- ============================ --
('Balrog de Moria', 70, 8000, 4500, 8);



SELECT * FROM tb_personagens;


-- Poder de Ataque > 2000 --
SELECT *
FROM tb_personagens
WHERE poder_ataque > 2000;

-- Defesa Entre 1k & 2k --
SELECT *
FROM tb_personagens
WHERE poder_defesa BETWEEN 1000 AND 2000;

-- Com Letra MW no Nome --
SELECT *
FROM tb_personagens
WHERE nome_personagem LIKE '%mw%';

-- Inner Join --
SELECT 
    p.id_personagem,
    p.nome_personagem,
    p.nivel,
    p.poder_ataque,
    p.poder_defesa,
    c.id_classe,
    c.tipo_classe,
    c.poder_base,
    c.descricao
FROM tb_personagens AS p
INNER JOIN tb_classes AS c
    ON p.id_classe = c.id_classe
    ORDER BY p.nivel DESC;
    
    -- Procurando Elfos --
    SELECT 
    p.id_personagem,
    p.nome_personagem,
    p.nivel,
    p.poder_ataque,
    p.poder_defesa,
    c.tipo_classe
FROM tb_personagens AS p
INNER JOIN tb_classes AS c
    ON p.id_classe = c.id_classe
WHERE c.tipo_classe = 'Elfo';







    



