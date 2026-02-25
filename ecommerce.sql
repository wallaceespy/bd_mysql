CREATE DATABASE db_ecommerce;
USE db_ecommerce;

CREATE TABLE tb_produtos(
id BIGINT AUTO_INCREMENT,
nome_produto VARCHAR(255) NOT NULL,
categoria VARCHAR(100),
estoque INT,
preco DECIMAL(10,2),
marca VARCHAR (100),
PRIMARY KEY (id)
);

insert into tb_produtos (nome_produto, categoria, estoque, preco, marca)
values
 ("Smartphone Pro", "Eletrônicos", 50, 4500.00, "TechCo"),
 ("Mouse Gamer", "Periféricos", 150, 250.00, "LogiX"),
 ("Monitor 27'", "Eletrônicos", 30, 1200.00, "Vision"),
 ("Teclado Mecânico", "Periféricos", 80, 450.00, "KeyClick"),
 ("Fone Bluetooth", "Áudio", 200, 180.00, "SoundBeat"),
 ("Cadeira Office", "Móveis", 15, 890.00, "Comfort"),
 ("Cabo HDMI", "Acessórios", 500, 45.00, "Genérico"),
 ("Notebook Ultra", "Informática", 10, 5200.00, "LapTop");
 
 SELECT * FROM tb_produtos WHERE preco > 500;
 SELECT * FROM tb_produtos WHERE preco < 500;
 
 UPDATE tb_produtos SET estoque = 45 WHERE id = 1;
 
 
 
 