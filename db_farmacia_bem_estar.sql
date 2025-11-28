CREATE DATABASE
	db_farmacia_bem_estar;
    
USE
	db_farmacia_bem_estar;
  -- TABELAS --  
CREATE TABLE tb_categoria 	(
	id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nome_categoria VARCHAR(50) NOT NULL,
    descricao VARCHAR (255)
    );
    
CREATE TABLE tb_produtos (
	id_produto INT AUTO_INCREMENT PRIMARY KEY,
    nome_produto VARCHAR (100) NOT NULL,
    fabricante VARCHAR (100),
    valor DECIMAL (10,2) NOT NULL,
    quantidade INT NOT NULL,
    id_categoria INT NOT NULL,
    
    FOREIGN KEY (id_categoria) 
    REFERENCES tb_categoria (id_categoria)
    );
    
    
    -- ADICIONANDO DADOS ÀS TABELAS --
INSERT INTO tb_categoria (nome_categoria, descricao) 
	VALUES 
		('Medicamentos', 'Remédios controlados, genéricos e de uso geral'),
		('Higiene Pessoal', 'Produtos de cuidado diário e limpeza corporal'),
		('Cosméticos', 'Produtos de beleza e cuidados estéticos'),
		('Vitaminas e Suplementos', 'Produtos vitamínicos e nutricionais'),
		('Perfumaria', 'Perfumes, colônias e produtos aromáticos');
        
INSERT INTO tb_produtos (nome_produto, fabricante, valor, quantidade, id_categoria)
     VALUES 
		('Dipirona Sódica 500mg', 'MedPharm', 12.50, 120, 1),
		('Ibuprofeno 400mg', 'HealTech', 18.90, 80, 1),
		('Shampoo Longas Tranças', 'BioDerma', 32.00, 50, 2),
		('Sabonete Líquido Erva Doce', 'Limparis', 14.00, 100, 2),
		('Creme Facial Nutritivo', 'BellaDerme', 65.00, 40, 3),
		('Vitamina C 1000mg', 'NutriPlus', 45.00, 70, 4),
		('Ômega 3 Ultra', 'HealthMax', 59.90, 60, 4),
		('Colônia Fresh Breeze', 'AromaLife', 89.90, 30, 5);
        
SELECT * FROM tb_categoria;
        
SELECT * FROM tb_produtos;
     
     
     
SELECT * FROM tb_produtos WHERE valor > 50.00;

SELECT * FROM tb_produtos WHERE valor BETWEEN 5.00 AND 60.00;

SELECT * FROM tb_produtos WHERE nome_produto LIKE '%C%';

-- INNER JOIN --
SELECT 
    p.id_produto,
    p.nome_produto,
    p.fabricante,
    p.valor,
    p.quantidade,
    c.nome_categoria,
    c.descricao
FROM tb_produtos AS p INNER JOIN tb_categoria AS c
    ON p.id_categoria = c.id_categoria;
    
SELECT 
    p.id_produto,
    p.nome_produto,
    p.valor,
    p.quantidade,
    c.nome_categoria
FROM tb_produtos AS p INNER JOIN tb_categoria AS c
    ON p.id_categoria = c.id_categoria
	WHERE c.nome_categoria = 'Cosméticos';
    
-- UPDATE --
UPDATE tb_produtos
SET valor = 49.90, 
	Quantidade = 90
WHERE nome_produto = 'Vitamina C 1000mg';

SELECT * FROM tb_produtos;

-- AUMENTANDO PRODUTOS DE UMA CATEGORIA EM 10% --

UPDATE tb_produtos
SET valor = valor * 1.10
WHERE id_categoria = 4;

SELECT * FROM tb_produtos;

-- REDUZINDO PREÇO --
UPDATE tb_produtos
SET valor = valor - 5.00
WHERE id_categoria = 4;

SELECT * FROM tb_produtos;









        
        
        
        
        
	
    