# 🎲 Projeto Mega-Sena – Banco de Dados SQL

![Modelo do Banco de Dados](./img/diagrama_megasena.png)

Este projeto demonstra a criação e utilização de um **banco de dados relacional em SQL Server**, simulando um cenário simples de apostas da **Mega-Sena**, desde o cadastro de usuários até a análise do resultado final.

---

## 📌 Objetivo do Projeto

O objetivo é:
- Praticar **DDL e DML**
- Trabalhar com **relacionamentos entre tabelas**
- Aplicar **constraints** (PK, FK, CHECK)
- Gerar uma **tabela analítica** pronta para consumo no **Power BI**

---

## 🗂️ Estrutura do Banco de Dados

![Estrutura das Tabelas](./img/estrutura_tabelas.png)

### 👤 Tabela `usuario`
Responsável por armazenar os dados dos usuários cadastrados no sistema.
- ID único do usuário
- Nome
- Idade (com validação mínima de 18 anos)

---

### 🎫 Tabela `cartela`
Representa as cartelas de apostas.
- Cada cartela pertence a um único usuário
- Relacionamento direto com a tabela `usuario`

---

### 🔢 Tabela `bola`
Armazena os números apostados em cada cartela.
- Cada cartela possui uma única combinação de números
- Relacionamento com a tabela `cartela`

---

### 📊 Tabela `tab_analise_power_bi`
Tabela final de análise, criada para facilitar relatórios e dashboards.
- Nome do usuário
- Situação da aposta (**VENCEDOR** ou **PERDEU**)
- Data automática da análise

---

## 🧠 Lógica de Negócio

![Lógica de Análise](./img/logica_analise.png)

A lógica de verificação funciona da seguinte forma:
- Os números apostados são comparados com a combinação vencedora
- Caso os números coincidam, o usuário é classificado como **VENCEDOR**
- Caso contrário, é classificado como **PERDEU**

---

## 🛠️ Tecnologias Utilizadas

- SQL Server
- SQL (DDL e DML)
- Modelagem Relacional
- Preparação de dados para Power BI

---

## ⚠️ Observações

Este projeto possui **finalidade educacional** e representa uma versão simplificada da Mega-Sena.  
A estrutura pode ser facilmente expandida para:
- Mais números por aposta
- Múltiplas cartelas por usuário
- Histórico de sorteios
- Integração com BI

---

📌 *Projeto desenvolvido para estudo de banco de dados, relacionamentos e consultas analíticas.*
