-- criação do banco de dados
CREATE DATABASE db_farmacia_bem_estar;
USE db_farmacia_bem_estar;

-- criação da tabela tb_categorias 
-- Atributos: nome da categoria e se precisa de receita 

CREATE TABLE tb_categorias (
id BIGINT AUTO_INCREMENT,
nome_categoria VARCHAR(255) NOT NULL,
requer_receita BOOLEAN,
PRIMARY KEY (id)
);

-- criação da tabela tb_produtos
-- atributos: nome, valor, validade e fabricante

CREATE TABLE tb_produtos(
id BIGINT AUTO_INCREMENT,
nome VARCHAR(255) NOT NULL,
valor DECIMAL(8,2),
validade DATE,
fabricante VARCHAR(255),
categoria_id BIGINT,
PRIMARY KEY (id),
FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

-- 5 registros na tabela categorias

INSERT INTO tb_categorias (nome_categoria, requer_receita)
VALUES
('Medicamentos', TRUE),
('Cosméticos', FALSE),
('Higiene Pessoal', FALSE),
('Suplementos', FALSE),
('Infantil', FALSE);

-- 8 registros na tabela produtos

INSERT INTO tb_produtos (nome, valor, validade, fabricante, categoria_id)
VALUES
('Amoxicilina', 65.00, '2025-12-31', 'Farmalab', 1),
('Shampoo Anticaspa', 45.90, '2026-06-15', 'BeautyCorp', 3),
('Protetor Solar FPS 50', 82.00, '2025-08-20', 'SunSkin', 2),
('Vitamina C', 35.00, '2027-01-10', 'NutriLife', 4),
('Fralda Descartável G', 55.00, '2026-10-05', 'BabySoft', 5),
('Creme Hidratante', 58.50, '2025-11-22', 'BeautyCorp', 2),
('Dexametasona', 12.00, '2024-12-01', 'MedGen', 1),
('Sabonete Líquido', 8.50, '2026-03-14', 'CleanUp', 3);

-- SELECT produtos com valor maior que R$ 50,00
SELECT * FROM tb_produtos WHERE valor > 50.00;

-- SELECT produtos com valor entre R$ 5,00 e R$ 60,00
SELECT * FROM tb_produtos WHERE valor BETWEEN 5.00 AND 60.00;

-- SELECT utilizando LIKE para produtos com a letra C no nome
SELECT * FROM tb_produtos WHERE nome LIKE '%C%';

-- SELECT utilizando INNER JOIN entre tb_produtos e tb_categorias

SELECT * FROM tb_produtos 
INNER JOIN tb_categorias ON tb_categorias.id = tb_produtos.categoria_id;

-- SELECT INNER JOIN para categoria específica - Ex: Cosméticos
SELECT * FROM tb_produtos 
INNER JOIN tb_categorias ON tb_categorias.id = tb_produtos.categoria_id
WHERE tb_categorias.nome_categoria = 'Cosméticos';





