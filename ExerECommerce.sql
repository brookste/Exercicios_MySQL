CREATE DATABASE db_Ecommerce;

USE db_Ecommerce;

CREATE TABLE tb_produto (
	id BIGINT AUTO_INCREMENT,
    nome VARCHAR (100) NOT NULL,
    quantidade INT,
    preco DECIMAL NOT NULL,
    datavalidade DATE,
    PRIMARY KEY (id)
);

INSERT INTO tb_produto (nome, quantidade, preco, datavalidade)
VALUES ("Arroz", 150, 19.99, "2026-03-01");
INSERT INTO tb_produto (nome, quantidade, preco, datavalidade)
VALUES ("Feijão", 250, 8.59, "2027-01-09");
INSERT INTO tb_produto (nome, quantidade, preco, datavalidade)
VALUES ("Macarrão", 98, 4.59, "2026-08-09");
INSERT INTO tb_produto (nome, quantidade, preco, datavalidade)
VALUES ("Molho de Tomate", 250, 1.98, "2027-06-02");
INSERT INTO tb_produto (nome, quantidade, preco, datavalidade)
VALUES ("Queijo Ralado", 300, 5.99, "2028-09-02");
INSERT INTO tb_produto (nome, quantidade, preco, datavalidade)
VALUES ("Leite", 500, 3.99, "2026-05-03");
INSERT INTO tb_produto (nome, quantidade, preco, datavalidade)
VALUES ("Fubá", 300, 6.59, "2028-03-09");
INSERT INTO tb_produto (nome, quantidade, preco, datavalidade)
VALUES ("Goiabada", 450, 3.00, "2029-09-07");

ALTER TABLE tb_produto MODIFY preco DECIMAL (10,2);

SELECT * FROM tb_produto;

SELECT * FROM tb_produto WHERE preco > 500;

SELECT * FROM tb_produto WHERE preco < 500;

UPDATE tb_produto SET preco = 35 WHERE id = 1;