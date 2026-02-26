CREATE DATABASE db_pizzaria;
USE db_pizzaria;

CREATE TABLE tb_categorias(
id BIGINT AUTO_INCREMENT,
descricao VARCHAR(255) NOT NULL,
tamanho VARCHAR(50),
PRIMARY KEY (id)
);

CREATE TABLE tb_pizzas (
id BIGINT AUTO_INCREMENT,
nome VARCHAR(255) NOT NULL,
valor DECIMAL(6,2),
massa VARCHAR(100),
borda_recheada BOOLEAN,
categoria_id BIGINT,
PRIMARY KEY (id),
FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias (descricao, tamanho) 
VALUES
('Salgada Tradicional', 'Grande'),
('Salgada Especial', 'Grande'),
('Doce', 'Broto'),
('Vegetariana', 'Média'),
('Premium', 'Grande');

insert into tb_pizzas (nome, valor, massa, borda_recheada, categoria_id)
values
('Mussarela', 42.00, 'Tradicional', false, 1),
('Calabresa', 45.50, 'Fina', false, 1),
('Margherita', 52.00, 'Tradicional', true, 4),
('Chocolate com Morango', 35.00, 'Fina', false, 3),
('Frango com Catupiry', 60.00, 'Grossa', true, 2),
('Quatro Queijos', 75.00, 'Tradicional', true, 5),
('Moda da Casa', 85.00, 'Grossa', true, 5),
('Abobrinha Especial', 48.00, 'Fina', false, 4);

-- SELECT pizzas com valor maior que R$ 45,00
SELECT * FROM tb_pizzas WHERE valor > 45.00;

-- SELECT pizzas com valor entre R$ 50,00 e R$ 100,00
SELECT * FROM tb_pizzas WHERE valor BETWEEN 50.00 AND 100.00;

-- SELECT utilizando LIKE para pizzas com a letra M no nome
SELECT * FROM tb_pizzas WHERE nome LIKE '%M%';

-- SELECT utilizando INNER JOIN entre tb_pizzas e tb_categorias
SELECT * FROM tb_pizzas 
INNER JOIN tb_categorias ON tb_categorias.id = tb_pizzas.categoria_id;

-- SELECT INNER JOIN para uma categoria específica - Ex: Doces
SELECT * FROM tb_pizzas 
INNER JOIN tb_categorias ON tb_categorias.id = tb_pizzas.categoria_id
WHERE tb_categorias.descricao = 'Doce';