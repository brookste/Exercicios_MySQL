CREATE DATABASE db_farmacia_bem_estar;

USE db_farmacia_bem_estar;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    descricao VARCHAR(255) NOT NULL,
    
	PRIMARY KEY(id)
);

INSERT INTO tb_categorias (nome, descricao)
VALUES ('Medicamentos', 'Remédios com e sem prescrição');
INSERT INTO tb_categorias (nome, descricao)
VALUES ('Vitaminas', 'Suplementos e vitaminas');
INSERT INTO tb_categorias (nome, descricao)
VALUES ('Cosméticos', 'Produtos de beleza');
INSERT INTO tb_categorias (nome, descricao)
VALUES ('Higiene', 'Itens de higiene pessoal');
INSERT INTO tb_categorias (nome, descricao)
VALUES ('Skin Care', 'Produtos para a pele');

CREATE TABLE tb_produtos (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    fabricante VARCHAR(100) NOT NULL,
    estoque INT NOT NULL,
    categoria_id BIGINT,
    
	PRIMARY KEY (id),
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);


INSERT INTO tb_produtos (nome, preco, fabricante, estoque, categoria_id)
VALUES
('Dipirona 1000mg', 10.90, 'Ache', 500, 1),
('Isotetinoína 20mg', 350, 'Althaia', 200, 1),
('Vitamina C', 11.90, 'Sidney Oliveira', 100, 2),
('Multivitaminico', 9.50, 'Cimed', 1000, 2),
('Creme Hidratante Corporal', 45.50, 'Dove', 900, 3),
('Creme Capilar', 55.00, 'Widi Care', 800, 3),
('Sabonete Liquido Netro', 10.00, 'Monange', 690, 4),
('Sabonte Facial', 49.00, 'Principia', 350, 5);


SELECT * FROM tb_produtos WHERE preco > 50;
SELECT * FROM tb_produtos WHERE preco > 5 AND preco < 60;
SELECT * FROm tb_produtos WHERE nome LIKE "%C%";

SELECT p.id, p.nome AS produto, p.preco, p.fabricante, p.estoque, 
	c.nome AS categoria, c.descricao
FROM tb_produtos p
INNER JOIN tb_categorias c ON p.categoria_id = c.id;


SELECT p.id, p.nome AS produto, p.preco, p.fabricante, p.estoque,
	c.nome AS categoria, c.descricao
FROM tb_produtos p
INNER JOIN tb_categorias c ON p.categoria_id = c.id
WHERE c.nome = "Higiene";