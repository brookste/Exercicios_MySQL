CREATE DATABASE db_pizzaria_legal;

USE db_pizzaria_legal;

CREATE TABLE tb_categoria (
id BIGINT AUTO_INCREMENT,
tipo VARCHAR (100) NOT NULL,
tamanho VARCHAR (50),

PRIMARY KEY (id)
);

INSERT INTO tb_categoria (tipo, tamanho)
VALUES ("Salgada", "Broto");
INSERT INTO tb_categoria (tipo, tamanho)
VALUES ("Doce", "Grande");
INSERT INTO tb_categoria (tipo, tamanho)
VALUES ("Vegetariana", "Média");
INSERT INTO tb_categoria (tipo, tamanho)
VALUES ("Vegana", "Extra Grande");
INSERT INTO tb_categoria (tipo, tamanho)
VALUES ("Especial", "Pizza Trem");

CREATE TABLE tb_pizzas (
id BIGINT AUTO_INCREMENT,
sabor VARCHAR (100) NOT NULL,
ingredientes VARCHAR (200),
tempo_preparo INT,
valor DECIMAL (10,2),
categoria_id BIGINT,

PRIMARY KEY (id),
FOREIGN KEY (categoria_id) REFERENCES tb_categoria(id)
);

INSERT INTO tb_pizzas (sabor, ingredientes, tempo_preparo, valor, categoria_id)
VALUES ("Marguerita", "Queijo mussarela, tomate, oregano e manjericao", 30, 45.50, 1);
INSERT INTO tb_pizzas (sabor, ingredientes, tempo_preparo, valor, categoria_id)
VALUES ("Espinafre", "Espinafre, molho de tomate, mussarela vegana e ricota defumada", 35, 48, 4);
INSERT INTO tb_pizzas (sabor, ingredientes, tempo_preparo, valor, categoria_id)
VALUES ("Chocolate com morango", "Chocolate ao leite e morangos picados", 25, 50, 2);
INSERT INTO tb_pizzas (sabor, ingredientes, tempo_preparo, valor, categoria_id)
VALUES ("Calabresa", "Calabresa e cebola", 35, 44.50, 5);
INSERT INTO tb_pizzas (sabor, ingredientes, tempo_preparo, valor, categoria_id)
VALUES ("Pepperoni", "Pepperoni e mussarela", 35, 55, 1);
INSERT INTO tb_pizzas (sabor, ingredientes, tempo_preparo, valor, categoria_id)
VALUES ("Brócolis", "Brócolis, requeijão e mussarela", 35, 48, 3);
INSERT INTO tb_pizzas (sabor, ingredientes, tempo_preparo, valor, categoria_id)
VALUES ("Frango com Catupiry", "Frango desfiado e catupiry original", 30, 50, 1);
INSERT INTO tb_pizzas (sabor, ingredientes, tempo_preparo, valor, categoria_id)
VALUES ("Banana Flambada", "Banana picada e chocolate branco gratinado", 30, 50, 2);

SELECT * FROM tb_pizzas WHERE valor > 45;
SELECT * FROM tb_pizzas WHERE valor > 50 AND valor < 100;
SELECT * FROm tb_pizzas WHERE sabor LIKE "%M%";

SELECT sabor, ingredientes, tempo_preparo, valor, categoria_id, tb_categoria.tipo, tb_categoria.tamanho
FROM tb_pizzas INNER JOIN tb_categoria
ON tb_pizzas.categoria_id = tb_categoria.id;

SELECT sabor, ingredientes, tempo_preparo, valor, categoria_id, tb_categoria.tipo, tb_categoria.tamanho
FROM tb_pizzas INNER JOIN tb_categoria
ON tb_pizzas.categoria_id = tb_categoria.id
WHERE tipo = 'doce';