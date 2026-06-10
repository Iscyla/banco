CREATE DATABASE locadora;

USE locadora;

CREATE TABLE diretor (
id_do_diretor INT PRIMARY KEY AUTO_INCREMENT,
nome VARCHAR (60)
);

CREATE TABLE filme (
id_do_filme INT PRIMARY KEY AUTO_INCREMENT,
titulo VARCHAR (30),
diretor INT,
genero VARCHAR (40),
ano_lancamento CHAR (4),
classificacao_indicativa INT,
FOREIGN KEY (diretor) REFERENCES diretor(id_do_diretor)
);

-- Insira 4 novos filmes, 4 novos clientes e 4 novas locações em suas respectivas tabelas
INSERT INTO filme (titulo, genero, ano_lancamento, classificacao_indicativa)
VALUES ('Gente Grande', 'Comedia', 2015, 18),
       ('Noiva Cadaver', 'Drama', 2004, 10),
       ('Galinha Pintadinha', 'Comedia', 2010, 5),
       ('BTS', 'Drama', 2026, 16);

CREATE TABLE cliente (
id_do_cliente INT PRIMARY KEY AUTO_INCREMENT,
nome VARCHAR (60),
e_mail VARCHAR (60),
cpf CHAR (11),
data_nascimento DATE,
sexo ENUM ('M', 'F')
);

-- Insira 4 novos filmes, 4 novos clientes e 4 novas locações em suas respectivas tabelas
INSERT INTO cliente (nome, e_mail, cpf, data_nascimento, sexo)
VALUES ('Amanda Vieira', 'Amanda@gmail.com', 12009290880, '2012/10/10', 'F'),
       ('Emilio Cocorico', 'Emilio@gmail.com', 12387698790, '2014/07/07', 'M'),
       ('Fifi Fofoca', 'Fifi@gmail.com', 12345687690, '1999/10/09', 'F'),
       ('Lady Gaga', 'Lala@gmail.com', 98765487689, '2010/10/08', 'F');

CREATE TABLE locacao (
id_da_locacao INT PRIMARY KEY AUTO_INCREMENT,
id_cliente INT,
id_filme INT,
data_emprestimo DATE,
data_devolucao_prevista DATE,
data_devolucao DATE,
FOREIGN KEY (id_cliente) REFERENCES cliente(id_do_cliente),
FOREIGN KEY (id_filme) REFERENCES filme(id_do_filme)
);

-- Insira 4 novos filmes, 4 novos clientes e 4 novas locações em suas respectivas tabelas
INSERT INTO locacao (data_emprestimo, data_devolucao_prevista, data_devolucao)
VALUES ('2026/09/07', '2026/09/10', '2026/09/12'),
       ('2025/07/08', '2025/08/06', '2025/08/09'),
       ('2026/09/09', '2026/09/09', '2026/09/09'),
       ('2026/09/09', '2026/10/10', '2026/10/11');

-- Insira 4 novos filmes, 4 novos clientes e 4 novas locações em suas respectivas tabelas


-- 1 Lista de todos os filmes do Steven Spielberg
SELECT *
FROM diretor AS d
JOIN filme AS f
ON d.id_do_diretor = f.diretor
WHERE nome = 'Steven Spielberg';

-- 2 Lista de todos os filmes por ordem de lançamento
SELECT titulo, ano_lancamento
FROM filme
ORDER BY ano_lancamento ASC;

-- 3 Lista de todos os filmes por do gênero Drama e Romance
SELECT titulo, genero
FROM filme
WHERE genero = 'Drama'
UNION
SELECT titulo, genero
FROM filme
WHERE genero = 'Romance';

-- 4 Lista de todos os filmes de terror com classificação de -18 anos
SELECT titulo, classificacao_indicativa
FROM filme
WHERE classificacao_indicativa < 18;

-- 5 Qual o nome filme mais locado?
SELECT titulo, COUNT(*) AS contagem
FROM locacao AS l
JOIN filme AS f
ON l.id_filme = f.id_do_filme
GROUP BY f.titulo ASC
ORDER BY contagem DESC
LIMIT 1;

-- 6 Qual o cliente com mais locações?
SELECT nome, COUNT(*) AS contagem
FROM locacao AS l
JOIN cliente AS c
ON c.id_do_cliente = l.id_cliente
GROUP BY c.nome ASC
ORDER BY contagem DESC
LIMIT 1;

-- 7 Qual o filme mais locado entre as mulheres?
SELECT titulo, COUNT(*) AS contagem_feminino
FROM locacao AS l
INNER JOIN cliente AS c
  ON c.id_do_cliente = l.id_cliente
INNER JOIN filme AS f
  ON l.id_filme = f.id_do_filme
WHERE c.sexo = 'F'
ORDER BY contagem_feminino DESC
LIMIT 1;

-- 8 Qual o filme mais locado entre os homens e do gênero ação?
SELECT titulo, COUNT(*) AS contagem_masculino
FROM locacao AS l
INNER JOIN cliente AS c
  ON c.id_do_cliente = l.id_cliente
INNER JOIN filme AS f
  ON l.id_filme = f.id_do_filme
WHERE c.sexo = 'M' AND f.genero = 'ação'
ORDER BY contagem_masculino DESC
LIMIT 1;

-- 9 Qual o filme locado pelo cliente do Id 7, e qual seu nome, e qual a data foi sua data de devolução?
SELECT l.id_cliente, c.nome, l.data_devolucao
FROM locacao AS l
INNER JOIN cliente AS c
  ON c.id_do_cliente = l.id_cliente
INNER JOIN filme AS f
  ON l.id_filme = f.id_do_filme
GROUP BY l.id_cliente = 7 DESC
LIMIT 1;

-- 10 Quais os filmes foram devolvidos após a data prevista?
SELECT f.titulo, l.data_devolucao_prevista, l.data_devolucao
FROM locacao AS l
JOIN filme AS f
ON l.id_filme = f.id_do_filme
WHERE data_devolucao > data_devolucao_prevista;

-- 11 Quantas vezes o filme “The Dark Knight” foi locado?
SELECT titulo, COUNT(*) AS contagem
FROM locacao AS l
JOIN filme AS f
ON l.id_filme = f.id_do_filme
WHERE f.titulo = 'The Dark Knight'
ORDER BY contagem DESC;

-- 12 Lista dos 5 filmes mais locados em ordem decrescente
SELECT titulo, COUNT(*) AS contagem
FROM locacao AS l
JOIN filme AS f
ON l.id_filme = f.id_do_filme
GROUP BY f.titulo ASC
ORDER BY contagem DESC
LIMIT 5;

-- 13 Lista dos 3 clientes com mais locações em ordem decrescente
SELECT nome, COUNT(*) AS contagem
FROM locacao AS l
JOIN cliente AS c
ON c.id_do_cliente = l.id_cliente
GROUP BY c.nome ASC
ORDER BY contagem DESC
LIMIT 3;

-- 14 Lista de filmes que não foram devolvidos
SELECT titulo, data_devolucao
FROM filme AS f 
LEFT JOIN locacao AS l 
ON l.id_filme = f.id_do_filme
ORDER BY data_devolucao IS NULL DESC;


-- 15 Lista de filmes sem locação
SELECT titulo, id_da_locacao
FROM filme AS f 
JOIN locacao AS l 
ON f.id_do_filme = l.id_filme
ORDER BY id_da_locacao IS NULL;
