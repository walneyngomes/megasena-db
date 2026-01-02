-- ================================
-- CRIAÇÃO DO BANCO DE DADOS
-- ================================

-- Cria o banco de dados chamado megasena
CREATE DATABASE megasena;

-- Define o banco megasena como banco em uso
USE megasena;


-- ================================
-- TABELA USUARIO
-- ================================

-- Cria a tabela usuario para armazenar os dados dos usuários
CREATE TABLE usuario (
	id_usuario INT,                               -- Identificador único do usuário
	idade INT,                                    -- Idade do usuário
	CONSTRAINT pk_id_usuario PRIMARY KEY (id_usuario), -- Chave primária
	CONSTRAINT chk_idade CHECK (idade >= 18)      -- Permite apenas usuários maiores de 18 anos
);

-- Adiciona a coluna nome à tabela usuario
ALTER TABLE usuario 
ADD nome VARCHAR(255);

-- Insere registros de usuários na tabela usuario
INSERT INTO usuario (id_usuario, idade, nome)
VALUES 
	(2, 29, 'mini ney'),
	(1, 20, 'Roberta Miranda');


-- ================================
-- TABELA CARTELA
-- ================================

-- Cria a tabela cartela, que representa as cartelas dos usuários
CREATE TABLE cartela (
	id_cartela INT,                               -- Identificador único da cartela
	id_usuario INT,                               -- Usuário dono da cartela
	CONSTRAINT pk_cartela PRIMARY KEY (id_cartela), -- Chave primária
	CONSTRAINT fk_usuario FOREIGN KEY (id_usuario)  -- Chave estrangeira
	REFERENCES usuario (id_usuario)
);

-- Insere uma cartela associada ao usuário de id 1
INSERT INTO cartela (id_cartela, id_usuario)
VALUES (2, 1);


-- ================================
-- TABELA BOLA
-- ================================

-- Cria a tabela bola, que armazena os números apostados em cada cartela
CREATE TABLE bola (
	id_bola INT,                                 -- Identificador único da aposta
	id_cartela INT UNIQUE,                       -- Relaciona a aposta a uma cartela (1 para 1)
	bola1 INT,                                   -- Primeiro número apostado
	bola2 INT,                                   -- Segundo número apostado
	CONSTRAINT pk_id_bola PRIMARY KEY (id_bola), -- Chave primária
	CONSTRAINT fk_cart FOREIGN KEY (id_cartela)  -- Chave estrangeira
	REFERENCES cartela (id_cartela)
);

-- Insere apostas com os números escolhidos
INSERT INTO bola (
	id_bola,
	id_cartela,
	bola1,
	bola2
)
VALUES
	(1, 2, 70, 90),
	(2, 1, 90, 90);

-- Consulta todos os registros da tabela bola
SELECT * 
FROM bola;


-- ================================
-- TABELA DE ANÁLISE (POWER BI)
-- ================================

-- Cria a tabela que armazenará o resultado da análise das apostas
CREATE TABLE tab_analise_power_bi (
	id_vencedor INT IDENTITY(1,1),               -- Identificador auto incremental
	nome VARCHAR(255),                            -- Nome do usuário
	situacao VARCHAR(255),                        -- Resultado da aposta (VENCEDOR ou PERDEU)
	data_corrente DATE DEFAULT CAST(GETDATE() AS DATE) -- Data atual do registro
);

-- Insere na tabela de análise o resultado da verificação das apostas
INSERT INTO tab_analise_power_bi (nome, situacao)
SELECT 
	u.nome,                                      -- Nome do usuário
	CASE 
		WHEN b.bola1 = 70 AND b.bola2 = 90 
			THEN 'VENCEDOR'                      -- Condição de vitória
		ELSE 'PERDEU'                            -- Caso contrário
	END AS situacao
FROM bola b
INNER JOIN cartela c 
	ON c.id_cartela = b.id_cartela
INNER JOIN usuario u 
	ON u.id_usuario = c.id_usuario;

-- Consulta final com os dados prontos para análise ou Power BI
SELECT * 
FROM tab_analise_power_bi;
