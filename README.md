<<<<<<< HEAD
# projeto-de-sql
=======
# Projeto SQL - Banco de Dados para E-commerce

## Descrição

Este projeto implementa um esquema lógico de banco de dados para um sistema de e-commerce. O modelo contempla clientes pessoa física (PF) e pessoa jurídica (PJ), fornecedores, vendedores, produtos, estoques, pedidos, pagamentos e entregas, com foco em garantir integridade e relacionamentos entre as entidades.

O projeto também inclui scripts para criação das tabelas, inserção de dados de exemplo e consultas SQL para recuperação de informações complexas.

---

## Estrutura do Banco de Dados

### Tabelas

- **clientes**: Armazena dados dos clientes, diferenciando PF e PJ com restrições para garantir consistência.
- **fornecedores**: Cadastro dos fornecedores dos produtos.
- **vendedores**: Informações dos vendedores, que podem estar vinculados a fornecedores.
- **produtos**: Produtos vendidos, relacionados aos fornecedores.
- **estoques**: Controle do estoque dos produtos em diferentes locais.
- **pedidos**: Registra os pedidos feitos pelos clientes.
- **itens_pedido**: Detalha os produtos que compõem cada pedido.
- **pagamentos**: Formas de pagamento associadas aos pedidos.
- **entregas**: Informações sobre status, código de rastreamento e datas de envio/entrega.

---

## Scripts SQL

- **01_create_database.sql**: Script para criar o banco de dados e todas as tabelas com suas constraints e relacionamentos.
- **02_insert_data.sql**: Script para inserir dados iniciais nas tabelas, para testes e validação.
- **03_queries.sql**: Consultas SQL que exemplificam como extrair informações relevantes, usando `JOIN`, `GROUP BY`, `HAVING`, `ORDER BY` e outras cláusulas.

---

## Exemplos de Consultas

- Quantidade de pedidos realizados por cada cliente.
- Identificação de vendedores que também são fornecedores.
- Relacionamento entre produtos, fornecedores e estoques.
- Listagem de fornecedores e os produtos que fornecem.


>>>>>>> 8d060da (projeto inicial com scripts SQL)
