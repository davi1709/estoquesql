CREATE TABLE Fornecedores (
    FornecedorID INT PRIMARY KEY AUTO_INCREMENT,
    NomeFornecedor VARCHAR(100) NOT NULL,
    Cidade VARCHAR(100)
);

CREATE TABLE Produtos (
    ProdutoID INT PRIMARY KEY AUTO_INCREMENT,
    NomeProduto VARCHAR(100) NOT NULL,
    Quantidade INT,
    Preco DECIMAL(10,2)
);

CREATE TABLE Estoque (
    EstoqueID INT PRIMARY KEY AUTO_INCREMENT,
    ProdutoID INT,
    FornecedorID INT,
    Quantidade INT,
    DataEntrada DATE,
    FOREIGN KEY (ProdutoID) REFERENCES Produtos(ProdutoID),
    FOREIGN KEY (FornecedorID) REFERENCES Fornecedores(FornecedorID)
);

INSERT INTO Fornecedores (NomeFornecedor, Cidade) VALUES
('Fornecedor A', 'São Paulo'),
('Fornecedor B', 'Rio de Janeiro');

INSERT INTO Produtos (NomeProduto, Quantidade, Preco) VALUES
('Notebook', 10, 3500.00),
('Mouse', 50, 80.00),
('Teclado', 30, 150.00);

INSERT INTO Estoque (ProdutoID, FornecedorID, Quantidade, DataEntrada) VALUES
(1, 1, 50, '2026-02-20'),
(2, 2, 100, '2026-02-21'),
(3, 1, 30, '2026-02-22');

SELECT p.NomeProduto, e.Quantidade, f.NomeFornecedor
FROM Estoque e
LEFT JOIN Produtos p ON e.ProdutoID = p.ProdutoID
LEFT JOIN Fornecedores f ON e.FornecedorID = f.FornecedorID
UNION
SELECT p.NomeProduto, e.Quantidade, f.NomeFornecedor
FROM Estoque e
RIGHT JOIN Produtos p ON e.ProdutoID = p.ProdutoID
RIGHT JOIN Fornecedores f ON e.FornecedorID = f.FornecedorID;

SELECT FornecedorID, SUM(Quantidade) AS TotalProdutos
FROM Estoque
GROUP BY FornecedorID;

ALTER TABLE Estoque ADD Observacao VARCHAR(200);
