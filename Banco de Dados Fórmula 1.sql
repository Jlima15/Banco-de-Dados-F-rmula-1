-- ***CRIAÇAO DO BANCO DE DADOS*****

create DATABASE db_formula1;
USE db_formula1;

-- ***CRIAÇAO DAS TABELAS*****

-- PAISES
CREATE TABLE tbl_paises (
    codigo INT PRIMARY KEY,
    nome VARCHAR(50)
);

-- EQUIPES

CREATE TABLE tbl_equipes (
    sigla VARCHAR(10) PRIMARY KEY,
    nome VARCHAR(50),
    cod_pais INT,
    FOREIGN KEY (cod_pais) REFERENCES tbl_paises(codigo)
);

-- PILOTOS

CREATE TABLE tbl_pilotos (
    numero INT PRIMARY KEY,
    nome VARCHAR(50),
    cod_pais INT,
    sigla_equipe VARCHAR(10),
    salario DECIMAL(10,2),

    FOREIGN KEY (cod_pais) REFERENCES tbl_paises(codigo),
    FOREIGN KEY (sigla_equipe) REFERENCES tbl_equipes(sigla)
);

-- CORRIDAS

CREATE TABLE tbl_corridas (
    sigla_gp VARCHAR(10) PRIMARY KEY,
    nome_gp VARCHAR(50),
    qtd_voltas INT
);

-- TABELA PARTICIPANTES

CREATE TABLE tbl_participantes (
    sigla_gp VARCHAR(10),
    num_piloto INT,
    posicao_largada INT,

    PRIMARY KEY (sigla_gp, num_piloto),

    FOREIGN KEY (sigla_gp) REFERENCES tbl_corridas(sigla_gp),
    FOREIGN KEY (num_piloto) REFERENCES tbl_pilotos(numero)
);

-- ***INSERINDO ELEMENTOS***** 

INSERT INTO tbl_paises VALUES
(1,'BRASIL'),
(2,'ITALIA'),
(3,'FRANCA');

-- INSERT EQUIPES

INSERT INTO tbl_equipes VALUES
('FER','Ferrari',2),
('MCL','McLaren',1),
('RBR','Redbull',3);

-- INSERT PILOTOS

INSERT INTO tbl_pilotos VALUES
(10,'Ayrton',1,'MCL',95000),
(11,'Felipe',1,'FER',85000),
(12,'Lucas',1,'RBR',72000),
(13,'Bruno',1,'MCL',68000),
(14,'Carlos',1,'FER',105000),

(20,'Mario',2,'FER',99000),
(21,'Luigi',2,'MCL',76000),
(22,'Enzo',2,'RBR',83000),

(30,'Pierre',3,'RBR',71000),
(31,'Jean',3,'MCL',65000);

-- CORRIDAS

INSERT INTO tbl_corridas VALUES
('BRA','GP Brasil',71),
('ITA','GP Italia',63),
('FRA','GP Franca',53);

-- INSERT PARTICIPANTES

INSERT INTO tbl_participantes VALUES
('BRA',10,1),
('BRA',20,2),
('ITA',11,1),
('ITA',21,2),
('FRA',30,1),
('FRA',12,2);

-- ***LISTANDO ELEMENTOS***** 

-- 3. Países com B e terminam com L

SELECT nome
FROM tbl_paises
WHERE nome LIKE 'B%L';

-- 4. Pilotos do Brasil, Itália e França

SELECT tbl_pilotos.nome
FROM tbl_pilotos
JOIN tbl_paises
ON tbl_pilotos.cod_pais = tbl_paises.codigo;

-- 5. Nome dos pilotos

SELECT nome
FROM tbl_pilotos;

-- 6. Nome do GP e voltas USANDO (ALIAS)

SELECT 
nome_gp AS GP,
qtd_voltas AS Voltas
FROM tbl_corridas;

-- 7. Pilotos e países

SELECT 
tbl_pilotos.nome AS Piloto,
tbl_paises.nome AS Pais
FROM tbl_pilotos
JOIN tbl_paises
ON tbl_pilotos.cod_pais = tbl_paises.codigo;



-- 10. Salários entre 70 e 100 mil

SELECT nome, salario
FROM tbl_pilotos
WHERE salario BETWEEN 70000 AND 100000;

-- 11. Média salarial por país

SELECT 
cod_pais,
AVG(salario) AS media
FROM tbl_pilotos
GROUP BY cod_pais;

-- 12. Salários diferentes

SELECT DISTINCT salario
FROM tbl_pilotos
ORDER BY salario;