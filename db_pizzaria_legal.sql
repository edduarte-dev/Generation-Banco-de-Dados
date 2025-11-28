CREATE DATABASE 
	db_pizzaria_legal;
USE 
 db_pizzaria_legal;
 
 -- Criando Tabela Categorias --
CREATE TABLE tb_categorias (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nome_categoria VARCHAR(50) NOT NULL,
    descricao VARCHAR(255)
);

-- Criando Tabela de Pizzas --
CREATE TABLE tb_pizzas (
    id_pizza INT AUTO_INCREMENT PRIMARY KEY,
    nome_pizza VARCHAR(100) NOT NULL,
    tamanho VARCHAR(5) NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    ingredientes VARCHAR(255),
    id_categoria INT NOT NULL,

    FOREIGN KEY (id_categoria) REFERENCES tb_categorias(id_categoria)
);

-- Inserindo dados em Categorias --
INSERT INTO 
	tb_categorias (nome_categoria, descricao) 
VALUES
		('Tradicional', 'Pizzas clássicas com sabores tradicionais'),
		('Especial', 'Pizzas com ingredientes selecionados e receitas exclusivas'),
		('Doce', 'Pizzas doces com chocolate, frutas e coberturas especiais'),
		('Vegana', 'Pizzas livres de ingredientes de origem animal'),
		('Vegetariana', 'Pizzas sem carne, com vegetais frescos'),
		('Bebidas', 'Bebidas complementares do cardápio da pizzaria');
        
SELECT * FROM 
	tb_categorias;
  
  -- Inserindo dados em Pizzas --
  INSERT INTO 
	tb_pizzas (nome_pizza, tamanho, valor, ingredientes, id_categoria) VALUES
		('Calabresa', 'G', 45.00, 'Calabresa, cebola, queijo mussarela e orégano', 1),
		('Portuguesa', 'M', 48.00, 'Presunto, ovo, cebola, pimentão, azeitona e queijo', 1),
		('Frango com Catupiry Especial', 'G', 62.00, 'Frango desfiado, catupiry original e orégano', 2),
		('Cheddar Bacon Premium', 'G', 68.00, 'Queijo cheddar especial, bacon crocante e cebola', 2),
		('Chocolate com Morango', 'M', 55.00, 'Chocolate ao leite, morangos frescos e granulado', 3),
		('Vegana da Casa', 'G', 50.00, 'Queijo vegano, tomate, rúcula, manjericão e azeite', 4),
		('Quatro Queijos Vegetariana', 'M', 58.00, 'Mussarela, parmesão, provolone e gorgonzola', 5),
		('Refrigerante 2L', 'Único', 12.00, 'Refrigerante sabor cola 2L', 6);

SELECT * FROM 
	tb_pizzas;
    
-- Retornando Pizzas valor > 45 --
SELECT *
FROM tb_pizzas
WHERE valor > 45.00
ORDER BY valor DESC;

-- Retornando Pizzas Entre 50 & 100 --
SELECT *
FROM tb_pizzas
WHERE valor BETWEEN 50.00 AND 100.00
ORDER BY valor DESC;

-- LIKE ROLLING M --
SELECT *
FROM tb_pizzas
WHERE nome_pizza LIKE '%M%';


-- INNER JOIN --
SELECT 
    p.id_pizza,
    p.nome_pizza,
    p.tamanho,
    p.valor,
    p.ingredientes,
    c.nome_categoria,
    c.descricao
FROM tb_pizzas AS p
INNER JOIN tb_categorias AS c
    ON p.id_categoria = c.id_categoria
    ORDER BY c.nome_categoria;
    
SELECT 
    p.id_pizza,
    p.nome_pizza,
    p.tamanho,
    p.valor,
    p.ingredientes,
    c.nome_categoria
FROM tb_pizzas AS p
INNER JOIN tb_categorias AS c
    ON p.id_categoria = c.id_categoria
WHERE c.nome_categoria = 'Doce';











