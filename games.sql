CREATE DATABASE db_generation_game_online;
 USE db_generation_game_online;

CREATE TABLE tb_classes(
id BIGINT AUTO_INCREMENT,
nome_classe VARCHAR(255) NOT NULL,
tipo_arma VARCHAR(255),
PRIMARY KEY (id)
);

CREATE TABLE tb_personagens (
id BIGINT AUTO_INCREMENT,
nome VARCHAR(255) NOT NULL,
nivel INT,
poder_ataque INT,
poder_defesa INT,
classe_id BIGINT,
PRIMARY KEY (id),
FOREIGN KEY (classe_id) REFERENCES tb_classes(id)
);

-- Inserindo Classes
INSERT INTO tb_classes (nome_classe, tipo_arma) VALUES 
('Guerreiro', 'Espada'),
('Mago', 'Cajado'),
('Arqueiro', 'Arco'),
('Assassino', 'Adagas'),
('Clérigo', 'Livro Sagrado');

-- Inserindo Personagens
INSERT INTO tb_personagens (nome, nivel, poder_ataque, poder_defesa, classe_id) VALUES 
('Arthur', 50, 2500, 1500, 1),
('Merlin', 60, 3000, 800, 2),
('Legolas', 45, 2100, 1100, 3),
('Ezio', 55, 2800, 900, 4),
('Geralt', 70, 3500, 2000, 1),
('Katniss', 30, 1800, 1200, 3),
('Gandalf', 80, 4000, 1500, 2),
('Jaskier', 10, 500, 500, 5);

-- Poder de ataque maior que 2000
SELECT * FROM tb_personagens WHERE poder_ataque > 2000;

-- Poder de defesa entre 1000 e 2000
SELECT * FROM tb_personagens WHERE poder_defesa BETWEEN 1000 AND 2000;

-- Personagens com a letra "C" no nome
SELECT * FROM tb_personagens WHERE nome LIKE '%c';

-- Unindo as duas tabelas
SELECT * FROM tb_personagens
INNER JOIN tb_classes ON tb_classes.id = tb_personagens.classe_id;

-- INNER JOIN para uma classe específica

SELECT * fROM tb_personagens 
INNER JOIN tb_classes ON tb_classes.Id = tb_personagens.Classe_id
WHERE tb_classes.Nome_classe = 'Arqueiro';
