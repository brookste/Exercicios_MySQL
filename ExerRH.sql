CREATE DATABASE db_recursosHumanos;

USE db_recursosHumanos;

CREATE TABLE tb_funcionarios(
id BIGINT AUTO_INCREMENT,
	nome VARCHAR (200) NOT NULL,
	idade INT,
	cargo VARCHAR (100) NOT NULL,
	setor VARCHAR (100) NOT NULL,
	salario DECIMAL (10,2),
    PRIMARY KEY (id)
);

INSERT INTO tb_funcionarios(nome, idade, cargo, setor, salario)
VALUES ("Pedro Paschal", 56, "Analista Sênior Vendas", "Vendas", 9750);
INSERT INTO tb_funcionarios(nome, idade, cargo, setor, salario)
VALUES("Hannah Montana", 27, "Analista Jr. Compras", "Supply", 3150.90);
INSERT INTO tb_funcionarios(nome, idade, cargo, setor, salario)
VALUES ("Michael Scott", 43, "Gerente de Vendas", "Vendas", 14950);
INSERT INTO tb_funcionarios(nome, idade, cargo, setor, salario)
VALUE ("Finn Hudson", 25, "Estagiário", "Logistica", 2000);
INSERT INTO tb_funcionarios(nome, idade, cargo, setor, salario)
VALUE ("Carrie Bradshow", 19, "Recepcionista", "Recepcao", 1999);

SELECT * FROM tb_funcionarios WHERE salario > 2000;

SELECT * FROM tb_funcionarios WHERE salario < 2000;

UPDATE tb_funcionarios SET salario = 2300 WHERE id = 5;
