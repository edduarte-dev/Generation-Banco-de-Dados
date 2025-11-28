# 📄 Bancos de Dados – Atividade SQL (Game, Pizzaria e Farmácia)

[![License](https://img.shields.io/badge/license-MIT-blue)](LICENSE)
[![SQL](https://img.shields.io/badge/SQL-Standard-orange)](#)

Resumo dos projetos com foco em modelagem relacional, integridade referencial e consultas SQL.

## Sumário
- [Visão Geral](#visão-geral)
- [Conteúdo do Repositório](#conteúdo-do-repositório)
- [Estrutura dos Bancos](#estrutura-dos-bancos)
  - [Game Online (db_generation_game_online)](#game-online-database)
  - [Pizzaria (db_pizzaria_legal)](#pizzaria-database)
  - [Farmácia (db_farmacia_bem_estar)](#farmácia-database)
- [Como Executar / Importar](#como-executar--importar)
- [Exemplos de Consultas](#exemplos-de-consultas)


---

## Visão Geral
Três bancos de dados de exemplo, cada um com:
- Tabelas com chaves primárias e estrangeiras.
- Scripts de criação e inserção de dados.
- Consultas demonstrativas com filtros, JOINs, UPDATEs e SELECTs.

---

## Conteúdo do Repositório
- scripts/
  - db_generation_game_online.sql — Criação, FK, INSERTs e consultas (Game)
  - db_pizzaria_legal.sql — Criação, FK, INSERTs e consultas (Pizzaria)
  - db_farmacia_bem_estar.sql — Criação, FK, INSERTs, UPDATEs e consultas (Farmácia)
- assets/
  - er_game.png — Diagrama ER do DB Game (se disponível)
  - er_pizzaria.png
  - er_farmacia.png
- README.md
- LICENSE

**Observação:** Ajuste os nomes de arquivos e diretórios ao seu repositório real.

---

## Estrutura dos Bancos

### 🧙‍♂️ Game Online (db_generation_game_online)
- Tabelas:
  - tb_classes (id, nome, descrição)
  - tb_personagens (id, nome, ataque, defesa, classe_id)
- Relação: 1:N (classes -> personagens)
- Objetivos das queries: SELECTs com filtros (ataque > 2000, defesa BETWEEN 1000 AND 2000), LIKE, INNER JOIN.

### 🍕 Pizzaria (db_pizzaria_legal)
- Tabelas:
  - tb_categorias (id, nome)
  - tb_pizzas (id, nome, tamanho, valor, ingredientes, categoria_id)
- Conteúdo: 6 categorias, 8 pizzas.
- Queries: filtros por valor, BETWEEN, LIKE, INNER JOIN.

### 💊 Farmácia (db_farmacia_bem_estar)
- Tabelas:
  - tb_categorias (id, nome)
  - tb_produtos (id, nome, fabricante, valor, estoque, categoria_id)
- Operações: INSERTs, UPDATEs (individual e em lote), SELECT com filtros.

---

## Como Executar / Importar
Exemplos em Windows (PowerShell) e para os DB engines mais comuns:

SQLite (usar sqlite3):
- PowerShell:
  - type db_generation_game_online.sql | sqlite3 db_generation_game_online.db

MySQL:
- Crie o banco:
  - mysql -u root -p -e "CREATE DATABASE db_generation_game_online;"
- Importe o script:
  - mysql -u root -p db_generation_game_online < db_generation_game_online.sql

PostgreSQL:
- Criar banco:
  - createdb db_generation_game_online
- Importar:
  - psql -U username -d db_generation_game_online -f db_generation_game_online.sql

Observação: ajuste usernames, passwords e paths conforme seu ambiente.

---

## Exemplos de Consultas
Exemplos que demonstram o conteúdo e aprendizado:

Game
- Personagens com ataque maior que 2000:
  - SELECT nome, ataque FROM tb_personagens WHERE ataque > 2000;
- Personagens com defesa entre 1000 e 2000 com nome similar:
  - SELECT p.nome, p.defesa, c.nome as classe FROM tb_personagens p JOIN tb_classes c ON p.classe_id = c.id WHERE p.defesa BETWEEN 1000 AND 2000 AND p.nome LIKE '%ar%';

Pizzaria
- Pizzas com valor entre 30 e 60:
  - SELECT nome, tamanho, valor FROM tb_pizzas WHERE valor BETWEEN 30 AND 60 ORDER BY valor;

Farmácia
- Atualizar estoque em lote:
  - UPDATE tb_produtos SET estoque = estoque + 10 WHERE categoria_id = 2;

---

