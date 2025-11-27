-- Seleção Banco de Dados --
USE generation_rh;

-- Criando Tabela Endereço  --
CREATE TABLE db_endereco (
    id_endereco INT AUTO_INCREMENT PRIMARY KEY,
    id_colaborador INT NOT NULL,
    rua VARCHAR(150) NOT NULL,
    numero VARCHAR(10) NOT NULL,
    complemento VARCHAR(50),
    bairro VARCHAR(100) NOT NULL,
    cidade VARCHAR(100) NOT NULL,
    estado CHAR(2) NOT NULL,
    cep VARCHAR(9) NOT NULL,

FOREIGN KEY (id_colaborador) REFERENCES tb_colaboradores(id)
);

-- Alterar o Nome da Tabela --
RENAME TABLE db_endereco 
TO tb_endereco;

-- Adicionando Dados --
INSERT INTO tb_endereco 
(id_colaborador, rua, numero, complemento, bairro, cidade, estado, cep)
VALUES
(1, 'Rua das Acácias', '120', 'Casa', 'Centro', 'Porto Alegre', 'RS', '90010-000'),
(2, 'Avenida Ipiranga', '4550', 'Bloco B', 'Partenon', 'Porto Alegre', 'RS', '90619-900'),
(3, 'Rua Bento Gonçalves', '987', NULL, 'Cidade Baixa', 'Porto Alegre', 'RS', '90050-570'),
(4, 'Rua Silva Só', '222', 'Apto 304', 'Azenha', 'Porto Alegre', 'RS', '90160-000'),
(5, 'Rua das Violetas', '88', 'Casa 02', 'Rubem Berta', 'Porto Alegre', 'RS', '91180-001'),
(6, 'Rua Domingos Crescêncio', '411', NULL, 'Santana', 'Porto Alegre', 'RS', '90040-060'),
(7, 'Rua Jerônimo de Ornelas', '320', 'Sala 12', 'Santana', 'Porto Alegre', 'RS', '90040-340'),
(8, 'Rua Coronel Bordini', '765', 'Apto 901', 'Auxiliadora', 'Porto Alegre', 'RS', '90440-001'),
(9, 'Rua Padre Chagas', '230', 'Fundos', 'Moinhos de Vento', 'Porto Alegre', 'RS', '90570-080'),
(10, 'Avenida Goethe', '1550', 'Cobertura', 'Rio Branco', 'Porto Alegre', 'RS', '90420-011');

-- Visualizando --
SELECT * 
FROM tb_endereco;

-- Retorno Entre Colaboradores & Endereço --
SELECT 
    tb_colaboradores.nome, 
    tb_endereco.*
FROM tb_colaboradores
LEFT JOIN tb_endereco
ON tb_colaboradores.id = tb_endereco.id_colaborador;


