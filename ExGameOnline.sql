CREATE DATABASE db_generation_game_online;

USE db_generation_game_online;

CREATE TABLE tb_classes(
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
	poder VARCHAR(255) NOT NULL,
	universo VARCHAR (255)
);

INSERT INTO tb_classes (poder, universo)
VALUES ("Superforça", "Arcanum Prime");
INSERT INTO tb_classes (poder, universo)
VALUES ("Teletransporte", "Solaris Rift");
INSERT INTO tb_classes (poder, universo)
VALUES ("Telepatia", "Reinos Abissais");
INSERT INTO tb_classes (poder, universo)
VALUES ("Habilidade de Caça", "Terra dos Titãs");
INSERT INTO tb_classes (poder, universo)
VALUES ("Pirocinese", "Neo-Orbit X");

SELECT * FROM tb_classes;

CREATE TABLE tb_personagens(
id BIGINT AUTO_INCREMENT,
nome VARCHAR (255) NOT NULL,
poder_ataque INT,
poder_defesa INT,
data_criacao DATE,
classe_id BIGINT,

PRIMARY KEY (id),
FOREIGN KEY (classe_id) REFERENCES tb_classes(id)
);

INSERT INTO tb_personagens(nome, poder_ataque, poder_defesa, data_criacao, classe_id)
VALUES ("Thorne Ironjaw", 1000, 800, "2017-08-17", 5);
INSERT INTO tb_personagens(nome, poder_ataque, poder_defesa, data_criacao, classe_id)
VALUES ("Vexa Plasmaflux", 2000, 1800, "2025-09-08", 4);
INSERT INTO tb_personagens(nome, poder_ataque, poder_defesa, data_criacao, classe_id)
VALUES ("Eldran Frostcaller", 3000, 2900, "2015-03-09", 2);
INSERT INTO tb_personagens(nome, poder_ataque, poder_defesa, data_criacao, classe_id)
VALUES ("Nym Shadowtail", 800, 450, "2022-04-30", 1);
INSERT INTO tb_personagens(nome, poder_ataque, poder_defesa, data_criacao, classe_id)
VALUES ("Rugor Marteluno", 700, 600, "2025-10-31", 2);
INSERT INTO tb_personagens(nome, poder_ataque, poder_defesa, data_criacao, classe_id)
VALUES ("Seraphina Voidheart", 7000, 6000, "2025-09-08", 3);
INSERT INTO tb_personagens(nome, poder_ataque, poder_defesa, data_criacao, classe_id)
VALUES ("Miko Gearshift", 7500, 5000, "2022-03-31", 4);
INSERT INTO tb_personagens(nome, poder_ataque, poder_defesa, data_criacao, classe_id)
VALUES ("Drakthor, o Devorador de Ecos", 900, 1000, "2025-03-31", 5);

SELECT * FROM tb_personagens;

SELECT * FROM tb_personagens WHERE poder_ataque > 2000;

SELECT * FROM tb_personagens WHERE poder_defesa > 1000 AND poder_defesa < 2000;

SELECT * FROM tb_personagens WHERE nome LIKE "%C%";

SELECT nome, poder_ataque, poder_defesa, data_criacao, tb_classes.poder, tb_classes.universo
FROM tb_personagens INNER JOIN tb_classes 
ON tb_personagens.classe_id = tb_classes.id;

SELECT nome, poder_ataque, poder_defesa, data_criacao, tb_classes.poder, tb_classes.universo
FROM tb_personagens INNER JOIN tb_classes 
ON tb_personagens.classe_id = tb_classes.id
WHERE poder = "Habilidade de Caça";