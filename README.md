📄 README – Banco de Dados Recursos Humanos (generation_db)
Descrição

Este projeto apresenta a construção do banco de dados generation_db, desenvolvido para armazenar informações do setor de Recursos Humanos. O sistema utiliza duas tabelas principais: tb_colaboradores e tb_endereco, aplicando conceitos de modelagem relacional e integridade referencial.

👨‍🏫 "Os arquivos .SQL contêm comentários que explicam e direcionam as etapas desenvolvidas, contribuindo para a compreensão do conteúdo."

🗄️ Estrutura das Tabelas
1. tb_colaboradores

Armazena dados dos colaboradores.

id (PK)

cpf

nome

telefone

cargo

data_admissao

2. tb_endereco

Armazena os endereços vinculados aos colaboradores.

id_endereco (PK)

id_colaborador (FK → tb_colaboradores.id)

rua, numero, complemento

bairro, cidade, estado

cep
