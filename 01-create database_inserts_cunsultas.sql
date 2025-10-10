-- 1. Criação do banco e seleção
CREATE DATABASE IF NOT EXISTS projeto_sql_01;
USE projeto_sql_01;

-- 2. Criação das tabelas

CREATE TABLE clientes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    tipo_cliente ENUM('PF', 'PJ') NOT NULL,
    cpf VARCHAR(11) UNIQUE,
    data_nascimento DATE,
    cnpj VARCHAR(14) UNIQUE,
    razao_social VARCHAR(100),
    CONSTRAINT chk_tipo_cliente
        CHECK (
            (tipo_cliente = 'PF' AND cpf IS NOT NULL AND data_nascimento IS NOT NULL AND cnpj IS NULL AND razao_social IS NULL) OR
            (tipo_cliente = 'PJ' AND cnpj IS NOT NULL AND razao_social IS NOT NULL AND cpf IS NULL AND data_nascimento IS NULL)
        )
);

CREATE TABLE fornecedores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);

CREATE TABLE vendedores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    fornecedor_id INT,
    CONSTRAINT fk_vendedor_fornecedor FOREIGN KEY (fornecedor_id) REFERENCES fornecedores(id)
);

CREATE TABLE produtos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    fornecedor_id INT NOT NULL,
    CONSTRAINT fk_produto_fornecedor FOREIGN KEY (fornecedor_id) REFERENCES fornecedores(id)
);

CREATE TABLE estoques (
    id INT AUTO_INCREMENT PRIMARY KEY,
    produto_id INT NOT NULL,
    local VARCHAR(100),
    quantidade INT NOT NULL,
    CONSTRAINT fk_estoque_produto FOREIGN KEY (produto_id) REFERENCES produtos(id)
);

CREATE TABLE pedidos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cliente_id INT NOT NULL,
    data_pedido TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_pedido_cliente FOREIGN KEY (cliente_id) REFERENCES clientes(id)
);

CREATE TABLE itens_pedido (
    id INT AUTO_INCREMENT PRIMARY KEY,
    pedido_id INT NOT NULL,
    produto_id INT NOT NULL,
    quantidade INT NOT NULL,
    preco_unitario DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_itempedido_pedido FOREIGN KEY (pedido_id) REFERENCES pedidos(id),
    CONSTRAINT fk_itempedido_produto FOREIGN KEY (produto_id) REFERENCES produtos(id)
);

CREATE TABLE pagamentos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    pedido_id INT NOT NULL,
    forma_pagamento VARCHAR(50) NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_pagamento_pedido FOREIGN KEY (pedido_id) REFERENCES pedidos(id)
);

CREATE TABLE entregas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    pedido_id INT NOT NULL,
    status_entrega VARCHAR(50),
    codigo_rastreio VARCHAR(100),
    data_envio TIMESTAMP NULL,
    data_entrega TIMESTAMP NULL,
    CONSTRAINT fk_entrega_pedido FOREIGN KEY (pedido_id) REFERENCES pedidos(id)
);

-- 3. Inserção de dados nas tabelas pai primeiro

INSERT INTO clientes (nome, email, tipo_cliente, cpf, data_nascimento) VALUES
('Maria Silva', 'maria@gmail.com', 'PF', '12345678901', '1990-05-15'),
('João Souza', 'joao@gmail.com', 'PF', '98765432100', '1985-09-20');

INSERT INTO clientes (nome, email, tipo_cliente, cnpj, razao_social) VALUES
('Empresa XYZ', 'contato@xyz.com', 'PJ', '11222333000199', 'XYZ Soluções');

INSERT INTO fornecedores (nome) VALUES
('Fornecedor A'),
('Fornecedor B');

INSERT INTO vendedores (nome, fornecedor_id) VALUES
('Carlos Vendedor', NULL),
('Lucas Vendedor', 1);

INSERT INTO produtos (nome, preco, fornecedor_id) VALUES
('Notebook Dell', 3500.00, 1),
('Mouse Logitech', 150.00, 2),
('Teclado Mecânico', 300.00, 2);

INSERT INTO estoques (produto_id, local, quantidade) VALUES
(1, 'Centro SP', 10),
(2, 'Rio de Janeiro', 25),
(3, 'Belo Horizonte', 15);

INSERT INTO pedidos (cliente_id) VALUES
(1),
(1),
(2),
(3);

INSERT INTO itens_pedido (pedido_id, produto_id, quantidade, preco_unitario) VALUES
(1, 1, 1, 3500.00),
(1, 2, 2, 150.00),
(2, 3, 1, 300.00),
(3, 2, 3, 150.00),
(4, 1, 5, 3500.00);

INSERT INTO pagamentos (pedido_id, forma_pagamento, valor) VALUES
(1, 'Cartão de Crédito', 3800.00),
(2, 'Pix', 300.00),
(3, 'Boleto', 450.00),
(4, 'Cartão de Crédito', 17500.00);

INSERT INTO entregas (pedido_id, status_entrega, codigo_rastreio, data_envio, data_entrega) VALUES
(1, 'Entregue', 'BR123456', '2025-10-01 10:00:00', '2025-10-03 14:00:00'),
(2, 'Em transporte', 'BR654321', '2025-10-02 09:00:00', NULL),
(3, 'Aguardando envio', NULL, NULL, NULL),
(4, 'Entregue', 'BR777777', '2025-10-01 11:00:00', '2025-10-04 16:00:00');

-- 4. Exemplos de queries complexas:

-- Quantos pedidos foram feitos por cada cliente?
SELECT c.nome AS cliente, COUNT(p.id) AS total_pedidos
FROM clientes c
LEFT JOIN pedidos p ON c.id = p.cliente_id
GROUP BY c.id, c.nome
ORDER BY total_pedidos DESC;

-- Algum vendedor também é fornecedor?
SELECT v.nome AS vendedor, f.nome AS fornecedor
FROM vendedores v
JOIN fornecedores f ON v.fornecedor_id = f.id;

-- Relação de produtos, fornecedores e estoques
SELECT p.nome AS produto, f.nome AS fornecedor, e.local, e.quantidade
FROM produtos p
JOIN fornecedores f ON p.fornecedor_id = f.id
JOIN estoques e ON p.id = e.produto_id
ORDER BY f.nome, p.nome;

-- Relação de nomes dos fornecedores e nomes dos produtos
SELECT f.nome AS fornecedor, p.nome AS produto
FROM fornecedores f
JOIN produtos p ON p.fornecedor_id = f.id
ORDER BY f.nome, p.nome;
