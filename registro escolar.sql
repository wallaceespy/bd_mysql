
-- 1. Criar o Banco de Dados para a Escola
CREATE DATABASE db_escola;
USE db_escola;
-- 2. Criar a tabela estudantes com 5 atributos
CREATE TABLE tb_estudantes(
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    turma VARCHAR(50),
    idade INT,
    nota DECIMAL(3,1), -- Atributo para o filtro de desempenho
    periodo VARCHAR(50),
    PRIMARY KEY (id)
);

-- 3. Inserir no mínimo 8 registros
INSERT INTO tb_estudantes (nome, turma, idade, nota, periodo)
VALUES 
("Lucas Pereira", "3º A", 17, 8.5, "Manhã"),
("Julia Ramos", "3º A", 16, 6.0, "Manhã"),
("Enzo Silva", "2º B", 15, 9.2, "Tarde"),
("Fernanda Lima", "1º C", 14, 5.5, "Noite"),
("Ricardo Mello", "2º B", 16, 7.0, "Tarde"),
("Amanda Souza", "3º A", 17, 4.8, "Manhã"),
("Bruno Garcia", "1º C", 15, 10.0, "Noite"),
("Sofia Mendes", "2º B", 16, 6.8, "Tarde");

-- 4. SELECT: Estudantes com nota MAIOR que 7.0
SELECT * FROM tb_estudantes WHERE nota > 7.0;
-- 5. SELECT: Estudantes com nota MENOR que 7.0
SELECT * FROM tb_estudantes WHERE nota < 7.0;

-- 6. Atualizar um registro
UPDATE tb_estudantes SET nota = 7.5 WHERE id = 8;