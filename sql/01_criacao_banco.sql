-- PROJETO: GESTAO LOGISTICA

CREATE DATABASE IF NOT EXISTS gestao_logistica;
USE gestao_logistica;

CREATE TABLE Cliente (
    idCliente INT AUTO_INCREMENT PRIMARY KEY
);

CREATE TABLE Pedido (
    idPedido INT AUTO_INCREMENT PRIMARY KEY,
    Cliente_idCliente INT NOT NULL,
    Status VARCHAR(45),

    CONSTRAINT fk_pedido_cliente
        FOREIGN KEY (Cliente_idCliente)
        REFERENCES Cliente(idCliente),

    UNIQUE KEY uq_pedido_cliente
        (idPedido, Cliente_idCliente)
);

CREATE TABLE Produto (
    idProduto INT AUTO_INCREMENT PRIMARY KEY
);


CREATE TABLE Fornecedor (
    idFornecedor INT AUTO_INCREMENT PRIMARY KEY
);

CREATE TABLE Estoque (
    idEstoque INT AUTO_INCREMENT PRIMARY KEY,
    Local VARCHAR(45)
);

CREATE TABLE Terceiro_Vendedor (
    idTerceiroVendedor INT AUTO_INCREMENT PRIMARY KEY
);

CREATE TABLE Produto_has_Fornecedor (
    Produto_idProduto INT NOT NULL,
    Fornecedor_idFornecedor INT NOT NULL,

    PRIMARY KEY (
        Produto_idProduto,
        Fornecedor_idFornecedor
    ),

    CONSTRAINT fk_phf_produto
        FOREIGN KEY (Produto_idProduto)
        REFERENCES Produto(idProduto),

    CONSTRAINT fk_phf_fornecedor
        FOREIGN KEY (Fornecedor_idFornecedor)
        REFERENCES Fornecedor(idFornecedor)
);


CREATE TABLE Produto_has_Pedido (
    Produto_idProduto INT NOT NULL,
    Pedido_idPedido INT NOT NULL,
    Pedido_Cliente_idCliente INT NOT NULL,

    PRIMARY KEY (
        Produto_idProduto,
        Pedido_idPedido,
        Pedido_Cliente_idCliente
    ),

    CONSTRAINT fk_php_produto
        FOREIGN KEY (Produto_idProduto)
        REFERENCES Produto(idProduto),

    CONSTRAINT fk_php_pedido
        FOREIGN KEY (
            Pedido_idPedido,
            Pedido_Cliente_idCliente
        )
        REFERENCES Pedido (
            idPedido,
            Cliente_idCliente
        )
);

CREATE TABLE Em_estoque (
    Produto_idProduto INT NOT NULL,
    Estoque_idEstoque INT NOT NULL,

    PRIMARY KEY (
        Produto_idProduto,
        Estoque_idEstoque
    ),

    CONSTRAINT fk_ee_produto
        FOREIGN KEY (Produto_idProduto)
        REFERENCES Produto(idProduto),

    CONSTRAINT fk_ee_estoque
        FOREIGN KEY (Estoque_idEstoque)
        REFERENCES Estoque(idEstoque)
);

CREATE TABLE Terceiro_Vendedor_has_Produto (
    Terceiro_Vendedor_idTerceiroVendedor INT NOT NULL,
    Produto_idProduto INT NOT NULL,

    PRIMARY KEY (
        Terceiro_Vendedor_idTerceiroVendedor,
        Produto_idProduto
    ),

    CONSTRAINT fk_tvp_vendedor
        FOREIGN KEY (
            Terceiro_Vendedor_idTerceiroVendedor
        )
        REFERENCES Terceiro_Vendedor(
            idTerceiroVendedor
        ),

    CONSTRAINT fk_tvp_produto
        FOREIGN KEY (Produto_idProduto)
        REFERENCES Produto(idProduto)
);


INSERT INTO Cliente (idCliente) VALUES
(1), (2), (3), (4), (5);

INSERT INTO Fornecedor (idFornecedor) VALUES
(1), (2), (3), (4);

INSERT INTO Produto (idProduto) VALUES
(1), (2), (3), (4), (5), (6), (7), (8);

INSERT INTO Estoque (idEstoque, Local) VALUES
(1, 'Brasilia'),
(2, 'Goiania'),
(3, 'Sao Paulo');

INSERT INTO Terceiro_Vendedor (idTerceiroVendedor) VALUES
(1), (2), (3);

INSERT INTO Pedido
(idPedido, Cliente_idCliente, Status)
VALUES
(1, 1, 'Entregue'),
(2, 2, 'Pendente'),
(3, 3, 'Em transporte'),
(4, 1, 'Entregue'),
(5, 4, 'Pendente'),
(6, 5, 'Em transporte');

INSERT INTO Produto_has_Fornecedor
(Produto_idProduto, Fornecedor_idFornecedor)
VALUES
(1, 1),
(2, 1),
(3, 2),
(4, 2),
(5, 3),
(6, 3),
(7, 4),
(8, 4);

INSERT INTO Produto_has_Pedido
(Produto_idProduto, Pedido_idPedido, Pedido_Cliente_idCliente)
VALUES
(1, 1, 1),
(2, 1, 1),
(3, 2, 2),
(4, 2, 2),
(5, 3, 3),
(6, 3, 3),
(2, 4, 1),
(7, 4, 1),
(1, 5, 4),
(8, 5, 4),
(3, 6, 5),
(5, 6, 5);

INSERT INTO Em_estoque
(Produto_idProduto, Estoque_idEstoque)
VALUES
(1, 1),
(2, 1),
(3, 2),
(4, 2),
(5, 3),
(6, 3),
(7, 1),
(8, 2);

INSERT INTO Terceiro_Vendedor_has_Produto
(Terceiro_Vendedor_idTerceiroVendedor, Produto_idProduto)
VALUES
(1, 1),
(1, 2),
(1, 3),
(2, 4),
(2, 5),
(2, 6),
(3, 7),
(3, 8);

SELECT * FROM Cliente;
SELECT * FROM Fornecedor;
SELECT * FROM Produto;
SELECT * FROM Estoque;
SELECT * FROM Terceiro_Vendedor;
SELECT * FROM Pedido;

SELECT * FROM Produto_has_Fornecedor;
SELECT * FROM Produto_has_Pedido;
SELECT * FROM Em_estoque;
SELECT * FROM Terceiro_Vendedor_has_Produto;


SELECT
    idCliente
FROM Cliente;


SELECT
    idPedido,
    Status
FROM Pedido;

SELECT
    idPedido,
    Cliente_idCliente,
    Status
FROM Pedido
WHERE Status = 'Pendente';


SELECT
    idEstoque,
    Local
FROM Estoque
WHERE Local = 'Brasilia';



SELECT
    Pedido_idPedido,
    COUNT(Produto_idProduto) AS Total_Produtos,

    CASE
        WHEN COUNT(Produto_idProduto) >= 2
            THEN 'Multiplos produtos'
        ELSE 'Produto unico'
    END AS Classificacao

FROM Produto_has_Pedido

GROUP BY Pedido_idPedido;


SELECT
    idPedido,
    Status,
    Cliente_idCliente
FROM Pedido
ORDER BY idPedido DESC;


SELECT
    Cliente_idCliente,
    COUNT(idPedido) AS Total_Pedidos
FROM Pedido
GROUP BY Cliente_idCliente
HAVING COUNT(idPedido) > 1;


SELECT
    Cliente.idCliente,
    Pedido.idPedido,
    Pedido.Status
FROM Cliente

INNER JOIN Pedido
    ON Cliente.idCliente = Pedido.Cliente_idCliente

ORDER BY Cliente.idCliente;


SELECT
    Produto.idProduto,
    Fornecedor.idFornecedor
FROM Produto

INNER JOIN Produto_has_Fornecedor
    ON Produto.idProduto =
       Produto_has_Fornecedor.Produto_idProduto

INNER JOIN Fornecedor
    ON Produto_has_Fornecedor.Fornecedor_idFornecedor =
       Fornecedor.idFornecedor;


SELECT
    Produto.idProduto,
    Estoque.idEstoque,
    Estoque.Local
FROM Produto

INNER JOIN Em_estoque
    ON Produto.idProduto = Em_estoque.Produto_idProduto

INNER JOIN Estoque
    ON Em_estoque.Estoque_idEstoque = Estoque.idEstoque

ORDER BY Estoque.Local;


SELECT
    Fornecedor.idFornecedor,
    COUNT(Produto_has_Fornecedor.Produto_idProduto)
        AS Total_Produtos

FROM Fornecedor

INNER JOIN Produto_has_Fornecedor
    ON Fornecedor.idFornecedor =
       Produto_has_Fornecedor.Fornecedor_idFornecedor

GROUP BY Fornecedor.idFornecedor

HAVING COUNT(Produto_has_Fornecedor.Produto_idProduto) > 1

ORDER BY Total_Produtos DESC;



SELECT
    Terceiro_Vendedor.idTerceiroVendedor,
    COUNT(Terceiro_Vendedor_has_Produto.Produto_idProduto)
        AS Total_Produtos

FROM Terceiro_Vendedor

INNER JOIN Terceiro_Vendedor_has_Produto
    ON Terceiro_Vendedor.idTerceiroVendedor =
       Terceiro_Vendedor_has_Produto.Terceiro_Vendedor_idTerceiroVendedor

GROUP BY Terceiro_Vendedor.idTerceiroVendedor

HAVING COUNT(Terceiro_Vendedor_has_Produto.Produto_idProduto) > 2

ORDER BY Total_Produtos DESC;
