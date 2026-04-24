-- Tabela ENDERECO
CREATE TABLE endereco (
    codigo_endereco INT PRIMARY KEY,
    cep VARCHAR(10) NOT NULL,
    rua VARCHAR(100) NOT NULL,
    numero VARCHAR(10) NOT NULL,
    cidade VARCHAR(50) NOT NULL,
    bairro VARCHAR(50) NOT NULL,
    estado VARCHAR(2) NOT NULL
);

-- Tabela CLIENTE
CREATE TABLE cliente (
    cpf VARCHAR(11) PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    rg VARCHAR(20),
    fk_codigo_endereco INT,
    data_nascimento DATE,
    
    FOREIGN KEY (fk_codigo_endereco) REFERENCES endereco(codigo_endereco)
);

-- Tabela PRODUTO
CREATE TABLE produto (
    codigo INT PRIMARY KEY,
    nome_produto VARCHAR(100) NOT NULL,
    descricao VARCHAR(255),
    quantidade INT NOT NULL,
    preco_unitario DECIMAL(10,2) NOT NULL
);

-- Tabela COMPRA
CREATE TABLE compra (
    fk_cpf_cliente VARCHAR(11),
    fk_codigo_produto INT,
    data_hora_compra DATETIME,
    valor_total_compra DECIMAL(10,2),

    PRIMARY KEY (fk_cpf_cliente, fk_codigo_produto, data_hora_compra),

    FOREIGN KEY (fk_cpf_cliente) REFERENCES cliente(cpf),
    FOREIGN KEY (fk_codigo_produto) REFERENCES produto(codigo)
);

INSERT INTO endereco VALUES
(1, '29010010', 'Rua A', '10', 'Serra', 'Centro', 'ES'),
(2, '29010020', 'Rua B', '20', 'Serra', 'Jardim', 'ES'),
(3, '29010030', 'Rua C', '30', 'Serra', 'Laranjeiras', 'ES'),
(4, '29010040', 'Rua D', '40', 'Vitória', 'Praia do Canto', 'ES'),
(5, '29010050', 'Rua E', '50', 'Vila Velha', 'Itaparica', 'ES'),
(6, '29010060', 'Rua F', '60', 'Cariacica', 'Campo Grande', 'ES'),
(7, '29010070', 'Rua G', '70', 'Serra', 'Feu Rosa', 'ES'),
(8, '29010080', 'Rua H', '80', 'Serra', 'Barcelona', 'ES'),
(9, '29010090', 'Rua I', '90', 'Vitória', 'Centro', 'ES'),
(10, '29010100', 'Rua J', '100', 'Vila Velha', 'Glória', 'ES');

INSERT INTO cliente VALUES
('11111111111', 'Ana Silva', '1234567', 1, '1995-01-10'),
('22222222222', 'Bruno Costa', '2345678', 2, '1992-05-20'),
('33333333333', 'Carlos Souza', '3456789', 3, '1990-07-15'),
('44444444444', 'Daniela Lima', '4567890', 4, '1998-09-25'),
('55555555555', 'Eduardo Alves', '5678901', 5, '1985-03-30'),
('66666666666', 'Fernanda Rocha', '6789012', 6, '1993-11-05'),
('77777777777', 'Gabriel Martins', '7890123', 7, '2000-12-12'),
('88888888888', 'Helena Freitas', '8901234', 8, '1997-04-18'),
('99999999999', 'Igor Ribeiro', '9012345', 9, '1991-06-22'),
('10101010101', 'Juliana Gomes', '1122334', 10, '1996-08-08');

INSERT INTO produto VALUES
(1, 'Mouse', 'Mouse USB', 50, 25.00),
(2, 'Teclado', 'Teclado mecânico', 30, 150.00),
(3, 'Monitor', 'Monitor 24 polegadas', 20, 800.00),
(4, 'Notebook', 'Notebook i5', 10, 3500.00),
(5, 'Impressora', 'Impressora HP', 15, 600.00),
(6, 'Headset', 'Headset gamer', 40, 120.00),
(7, 'Webcam', 'Webcam HD', 25, 90.00),
(8, 'HD Externo', '1TB USB 3.0', 18, 300.00),
(9, 'SSD', 'SSD 480GB', 35, 280.00),
(10, 'Placa de Vídeo', 'RTX 3060', 5, 2500.00),
(11, 'Fonte', 'Fonte 500W', 22, 200.00),
(12, 'Gabinete', 'Gabinete ATX', 12, 250.00),
(13, 'Memória RAM', '8GB DDR4', 28, 180.00),
(14, 'Processador', 'Ryzen 5', 14, 1200.00),
(15, 'Cooler', 'Cooler CPU', 33, 90.00),
(16, 'Roteador', 'Wi-Fi 5', 19, 150.00),
(17, 'Switch', '8 portas', 17, 130.00),
(18, 'Cabo HDMI', '2 metros', 60, 30.00),
(19, 'Pendrive', '32GB', 45, 40.00),
(20, 'Tablet', 'Tablet 10 polegadas', 9, 900.00);

INSERT INTO compra VALUES
('11111111111', 1, '2025-04-01 10:00:00', 25.00),
('22222222222', 2, '2025-04-01 11:00:00', 150.00),
('33333333333', 3, '2025-04-02 09:30:00', 800.00),
('44444444444', 4, '2025-04-02 14:00:00', 3500.00),
('55555555555', 5, '2025-04-03 16:20:00', 600.00),
('66666666666', 6, '2025-04-03 18:10:00', 120.00),
('77777777777', 7, '2025-04-04 08:45:00', 90.00),
('88888888888', 8, '2025-04-04 13:15:00', 300.00),
('99999999999', 9, '2025-04-05 17:50:00', 280.00),
('10101010101', 10, '2025-04-05 19:30:00', 2500.00),
('11111111111', 11, '2025-04-06 10:10:00', 200.00),
('22222222222', 12, '2025-04-06 11:40:00', 250.00),
('33333333333', 13, '2025-04-07 12:00:00', 180.00),
('44444444444', 14, '2025-04-07 15:25:00', 1200.00),
('55555555555', 15, '2025-04-08 16:55:00', 90.00),
('66666666666', 16, '2025-04-08 18:30:00', 150.00),
('77777777777', 17, '2025-04-09 09:05:00', 130.00),
('88888888888', 18, '2025-04-09 10:20:00', 30.00),
('99999999999', 19, '2025-04-10 14:45:00', 40.00),
('10101010101', 20, '2025-04-10 16:00:00', 900.00);

SELECT * FROM cliente;

SELECT * FROM endereco;

SELECT * FROM produto;

SELECT * FROM compra;

ALTER TABLE endereco
CHANGE rua logradouro VARCHAR(100);

ALTER TABLE produto
CHANGE nome_produto nome VARCHAR(100);

ALTER TABLE produto
CHANGE descricao descricao_curta VARCHAR(255);

ALTER TABLE compra
CHANGE valor_total_compra valor_total DECIMAL(10,2);

UPDATE compras
SET total = total * 0.90
WHERE total > 199.00;

UPDATE produtos
SET preco_unitario = preco_unitario * 1.05;

SELECT *
FROM compra
WHERE total > 200.00;

SELECT *
FROM compra
WHERE EXTRACT(MONTH FROM data_compra) = 4;

SELECT *
FROM compra
WHERE MONTH(data_compra) = 4;

SELECT nome, quantidade, preco_unitario
FROM produto
WHERE preco_unitario < 99.90;

DELETE FROM compra
WHERE data_compra < '2026-01-01';

SELECT * FROM COMPRA;

SELECT * FROM PRODUTO;

SELECT id_compra, data, valor FROM COMPRA;