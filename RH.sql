
CREATE DATABASE db_rh;
USE db_rh;

CREATE TABLE tb_colaboradores(
id BIGINT AUTO_INCREMENT,
nome VARCHAR(225) NOT NULL,
cargo VARCHAR(255) NOT NULL,
data_admissao DATE,
salario DECIMAL(10,2),
PRIMARY KEY (id)
);

INSERT INTO tb_colaboradores (nome, cargo, data_admissao, salario)
VALUES
 ("Ana Silva", "Desenvolvedora Frontend", "2023-01-15", 3500.00),
("João Souza", "Analista de Dados", "2022-11-10", 4200.00),
 ("Maria Oliveira", "Estagiária", "2024-02-01", 1500.00),
 ("Carlos Santos", "Suporte Técnico", "2023-06-20", 1900.00),
 ("Beatriz Costa", "Gerente de Projetos", "2021-05-12", 7500.00);
 
 SELECT * FROM tb_colaboradores WHERE salario > 2000;
 
 SELECT * FROM tb_colaboradores WHERE salario < 2000;
 
 UPDATE tb_colaboradores SET salario = 2100.00 WHERE id = 4;
 

 


