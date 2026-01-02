# Projeto Mega-Sena – Banco de Dados SQL

Este projeto tem como objetivo demonstrar a criação e manipulação de um banco de dados relacional utilizando **SQL Server**, simulando um cenário simples de apostas da Mega-Sena.

## Objetivo
Modelar usuários, cartelas e apostas, analisar os resultados e gerar uma tabela final de análise preparada para consumo em ferramentas de BI, como o **Power BI**.

## Estrutura do Banco de Dados

### Tabela `usuario`
Armazena os dados dos usuários cadastrados no sistema.
- Identificador único do usuário
- Idade com validação mínima de 18 anos
- Nome do usuário

### Tabela `cartela`
Representa as cartelas de apostas associadas aos usuários.
- Cada cartela pertence a um único usuário
- Relacionamento com a tabela `usuario` via chave estrangeira

### Tabela `bola`
Armazena os números apostados em cada cartela.
- Cada cartela possui uma única combinação de números
- Relacionamento com a tabela `cartela`

### Tabela `tab_analise_power_bi`
Tabela analítica criada para armazenar o resultado das apostas.
- Indica se o usuário foi **VENCEDOR** ou **PERDEU**
- Registra automaticamente a data da análise
- Estrutura ideal para relatórios e dashboards

## Lógica de Análise
A verificação do resultado é feita comparando os números apostados (`bola1` e `bola2`) com a combinação vencedora definida no sistema.  
Caso os números coincidam, o usuário é classificado como **VENCEDOR**, caso contrário como **PERDEU**.

## Tecnologias Utilizadas
- SQL Server
- SQL (DDL e DML)
- Modelagem Relacional
- Preparação de dados para Power BI

## Observações
Este projeto tem fins **didáticos**, sendo uma simulação simplificada da Mega-Sena. A lógica pode ser facilmente expandida para mais números, múltiplas cartelas por usuário e regras mais complexas.

---

📌 *Projeto desenvolvido para estudo de banco de dados, relacionamentos, constraints e consultas analíticas.*
