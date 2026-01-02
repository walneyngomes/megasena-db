-- Cria o banco de dados chamado megasena
create database megasena;

-- Define o banco megasena como banco em uso
use megasena;

-- Cria a tabela usuario para armazenar os dados dos usuários
create table usuario(
	id_usuario int,                -- Identificador único do usuário
	idade int,                     -- Idade do usuário
	CONSTRAINT pk_id_usuario primary key(id_usuario), -- Define a chave primária
	CONSTRAINT chk_idade check(idade>=18)              -- Garante idade mínima de 18 anos
);

-- Adiciona a coluna nome à tabela usuario
alter table usuario add nome varchar(255);

-- Insere registros de usuários na tabela
insert into usuario(id_usuario,idade,nome)
values 
	(2,29,'mini ney'),
	(1,20,'Roberta Miranda');

-- Cria a tabela cartela, relacionada ao usuário
create table cartela(
	id_cartela int,                -- Identificador único da cartela
	id_usuario int,                -- Usuário dono da cartela
	CONSTRAINT pk_cartela primary key (id_cartela),    -- Chave primária
	CONSTRAINT fk_usuario foreign key (id_usuario)     -- Chave estrangeira
	references usuario(id_usuario)
);

-- Insere uma cartela associada a um usuário
insert into cartela(id_cartela, id_usuario) values(2,1);

-- Cria a tabela bola, que armazena os números apostados
create table bola(
	id_bola int,                   -- Identificador único da aposta
	id_cartela int unique,         -- Relaciona a aposta a uma cartela (única)
	bola1 int,                     -- Primeiro número apostado
	bola2 int,                     -- Segundo número apostado
	CONSTRAINT pk_id_bola primary key(id_bola),        -- Chave primária
	CONSTRAINT fk_cart foreign key (id_cartela)        -- Chave estrangeira
	references cartela (id_cartela)
);

-- Insere apostas com números vinculadas às cartelas
insert into bola(
	id_bola,
	id_cartela,
	bola1,
	bola2
)
values
	(1,2,70,90),
	(2,1,90,90);

-- Retorna todos os registros da tabela bola
select * from bola;

-- Consulta que verifica se o usuário venceu ou perdeu com base nos números apostados
select 
	u.nome,
	case 
		when b.bola1 = 70 and b.bola2 = 90 then 'VENCEDOR'
		else 'PERDEU'
	end
from bola b
inner join cartela c
	ON c.id_cartela = b.id_cartela
inner join usuario u 
	ON u.id_usuario = c.id_usuario;
