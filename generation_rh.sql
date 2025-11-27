-- ATIVIDADE GENERATION --

-- Criar Data Base --
CREATE DATABASE generation_rh;

-- Seleção --
USE generation_rh;

-- Criar Tabela --
CREATE TABLE tb_colaboradores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cpf CHAR(11) NOT NULL UNIQUE,
    nome VARCHAR(100) NOT NULL,
    telefone VARCHAR(15),
    cargo VARCHAR(60) NOT NULL,
    data_admissao DATE NOT NULL
);

-- Criar Registro --
INSERT INTO tb_colaboradores (cpf, nome, telefone, cargo, data_admissao) VALUES
('12345678901', 'Ana Souza', '51991234567', 'Analista de RH', '2023-02-10'),
('23456789012', 'Bruno Oliveira', '51997654321', 'Assistente Administrativo', '2022-08-15'),
('34567890123', 'Carla Mendes', '51999887766', 'Recrutadora', '2023-05-20'),
('45678901234', 'Daniel Ribeiro', '51993456789', 'Desenvolvedor Júnior', '2024-01-05'),
('56789012345', 'Eduardo Duarte', '51999998888', 'Estagiário de TI', '2024-11-01'),
('67890123456', 'Fernanda Costa', '51992223344', 'Analista Financeira', '2021-09-30'),
('78901234567', 'Gabriel Lima', '51995556677', 'Suporte Técnico', '2023-07-12'),
('89012345678', 'Helena Pires', '51994443322', 'Coordenadora de RH', '2020-03-18'),
('90123456789', 'Igor Martins', '51996667788', 'Designer Gráfico', '2022-11-25'),
('01234567890', 'Juliana Rocha', '51998889900', 'Gerente de Projetos', '2019-06-01');

-- Adicionar Coluna Salário --
ALTER TABLE tb_colaboradores
ADD COLUMN salario DECIMAL(10,2) AFTER cargo;

-- Criar Registro em Salário --
UPDATE tb_colaboradores SET salario = 4200.00 WHERE cpf = '12345678901';
UPDATE tb_colaboradores SET salario = 2800.00 WHERE cpf = '23456789012';
UPDATE tb_colaboradores SET salario = 3500.00 WHERE cpf = '34567890123';
UPDATE tb_colaboradores SET salario = 4000.00 WHERE cpf = '45678901234';
UPDATE tb_colaboradores SET salario = 1500.00 WHERE cpf = '56789012345';
UPDATE tb_colaboradores SET salario = 3800.00 WHERE cpf = '67890123456';
UPDATE tb_colaboradores SET salario = 2600.00 WHERE cpf = '78901234567';
UPDATE tb_colaboradores SET salario = 6500.00 WHERE cpf = '89012345678';
UPDATE tb_colaboradores SET salario = 3100.00 WHERE cpf = '90123456789';
UPDATE tb_colaboradores SET salario = 7200.00 WHERE cpf = '01234567890';

-- Selecionar Salário > 2K --
SELECT nome, cargo, salario
FROM tb_colaboradores
WHERE salario > 2000
ORDER BY salario DESC;

-- Selecionar Salário < 2K --
SELECT nome, cargo, salario
FROM tb_colaboradores
WHERE salario < 2000
ORDER BY salario DESC;

-- Alteração nos Dados --
UPDATE tb_colaboradores
SET salario = 4000.00,
    cargo = 'Desenvolvedor Júnior'
WHERE cpf = '56789012345';







