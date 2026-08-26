# 🏋️ Sistema de Gerenciamento de Academia — MySQL

## 📌 Sobre o projeto

Este projeto consiste na criação de um **banco de dados relacional para gerenciamento de uma academia**, desenvolvido utilizando **MySQL**.

O sistema foi desenvolvido com o objetivo de praticar conceitos de **modelagem de dados, criação de tabelas, relacionamentos entre entidades, inserção de dados e consultas SQL**, além da utilização de recursos mais avançados como **JOINs, funções de agregação, subconsultas, funções e procedures**.

---

## 🎯 Objetivos

O banco de dados permite gerenciar informações relacionadas a:

* 👤 Alunos
* 🧑‍🏫 Professores
* 🏷️ Categorias de planos
* 💳 Planos da academia
* 🏋️ Treinos
* 💰 Pagamentos
* 📅 Frequência dos alunos

Além disso, foram desenvolvidas consultas SQL de diferentes níveis de complexidade para obter informações relevantes sobre o funcionamento da academia.

---

## 🛠️ Tecnologias utilizadas

* **MySQL**
* **SQL**
* **MySQL Workbench** *(recomendado para execução e gerenciamento do banco)*

---

## 🗄️ Estrutura do Banco de Dados

O banco utilizado no projeto é:

```sql
db_Academia
```

### Tabelas

| Tabela           | Descrição                                   |
| ---------------- | ------------------------------------------- |
| `tbl_Aluno`      | Armazena os dados cadastrais dos alunos     |
| `tbl_Professor`  | Armazena os dados dos professores           |
| `tbl_Categoria`  | Categorias disponíveis na academia          |
| `tbl_Plano`      | Planos oferecidos pela academia             |
| `tbl_Treino`     | Treinos vinculados aos alunos e professores |
| `tbl_Pagamento`  | Registra os pagamentos dos alunos           |
| `tbl_Frequencia` | Registra os check-ins dos alunos            |

---

## 🔗 Relacionamentos

O banco utiliza **chaves primárias e estrangeiras** para estabelecer os relacionamentos entre as tabelas.

Principais relacionamentos:

```text
tbl_Categoria
      │
      └────── tbl_Plano
                  │
                  └────── tbl_Pagamento
                                  │
                                  └────── tbl_Aluno
                                             │
                       ┌─────────────────────┼─────────────────────┐
                       │                     │                     │
                 tbl_Treino            tbl_Frequencia        tbl_Pagamento
                       │
                       └────── tbl_Professor
```

### Principais chaves estrangeiras

* `tbl_Plano.id_Categoria` → `tbl_Categoria.id_Categoria`
* `tbl_Treino.id_Aluno` → `tbl_Aluno.id_Aluno`
* `tbl_Treino.id_Prof` → `tbl_Professor.id_Prof`
* `tbl_Pagamento.id_Aluno` → `tbl_Aluno.id_Aluno`
* `tbl_Pagamento.id_Plano` → `tbl_Plano.id_Plano`
* `tbl_Frequencia.id_Aluno` → `tbl_Aluno.id_Aluno`

---

## 📊 Dados de exemplo

O projeto já possui dados fictícios para testes, incluindo:

* 5 alunos
* 3 professores
* 3 categorias
* 4 planos
* 5 treinos
* 5 pagamentos
* 7 registros de frequência

Esses dados permitem testar as consultas e os relacionamentos entre as tabelas.

---

## 🔎 Consultas SQL

O projeto possui consultas divididas em três níveis.

### 🟢 Consultas básicas

Foram desenvolvidas consultas utilizando:

* `SELECT`
* `WHERE`
* `ORDER BY`
* Filtros por cidade
* Filtros por status de pagamento
* Ordenação de registros

Exemplos:

* Listar todos os alunos;
* Mostrar nome e telefone dos alunos;
* Listar professores;
* Consultar planos disponíveis;
* Buscar alunos por cidade;
* Consultar pagamentos pendentes ou vencidos.

---

### 🟡 Consultas intermediárias

Nesta etapa foram utilizados recursos como:

* `JOIN`
* `GROUP BY`
* `COUNT()`
* `SUM()`
* `AVG()`
* `ROUND()`

Algumas consultas desenvolvidas:

* Consultar o objetivo e a divisão do treino de cada aluno;
* Identificar o professor responsável por cada treino;
* Consultar os pagamentos junto ao plano contratado;
* Contar alunos por cidade;
* Contar alunos vinculados a cada professor;
* Calcular o total recebido pela academia;
* Calcular a média de preço dos planos;
* Contabilizar os check-ins de cada aluno.

---

### 🔴 Consultas avançadas

Foram utilizadas técnicas mais avançadas de SQL, incluindo:

* `HAVING`
* `DISTINCT`
* `LIMIT`
* `ORDER BY`
* Subconsultas
* Funções personalizadas
* Stored Procedures

Entre as consultas desenvolvidas estão:

* Identificar o professor com mais alunos;
* Identificar o plano mais contratado;
* Encontrar alunos com mais de um check-in;
* Encontrar planos acima da média de preço;
* Identificar alunos com pagamentos pendentes;
* Encontrar a cidade com maior número de alunos;
* Identificar professores com mais de um aluno.

---

## ⚙️ Função SQL

O projeto possui uma função chamada:

```sql
fn_status_pagamento()
```

Ela calcula automaticamente o status de um pagamento com base na **data de pagamento** e na **data de vencimento**.

A função pode retornar:

* `Pago`
* `Vencido`
* `Pendente`

Exemplo de utilização:

```sql
SELECT Nome_Aluno,
       fn_status_pagamento(Data_Pagamento, Data_Vencimento) AS Status
FROM tbl_Pagamento
JOIN tbl_Aluno USING(id_Aluno);
```

---

## 📦 Stored Procedure

Também foi criada a procedure:

```sql
sp_cadastrar_aluno()
```

Sua função é facilitar o cadastro de novos alunos no sistema.

A procedure recebe:

* Nome
* CPF
* E-mail
* Telefone
* Data de nascimento
* CEP
* Cidade

E retorna o ID gerado para o novo aluno.

Exemplo:

```sql
CALL sp_cadastrar_aluno(
    'Ana Paula',
    '321.654.987-00',
    'ana@gmail.com',
    '61999990006',
    '2000-04-20',
    '72050-000',
    'Brasilia'
);
```

---

## 🚀 Como executar o projeto

### 1. Instale o MySQL

Certifique-se de possuir o **MySQL Server** instalado.

O **MySQL Workbench** pode ser utilizado para facilitar a execução dos comandos.

### 2. Abra o arquivo SQL

Abra o arquivo do projeto no MySQL Workbench ou em outro cliente MySQL.

### 3. Execute o script

Execute o script completo para:

1. Criar o banco `db_Academia`;
2. Criar as tabelas;
3. Criar os relacionamentos;
4. Inserir os dados de exemplo;
5. Criar as consultas;
6. Criar a função `fn_status_pagamento`;
7. Criar a procedure `sp_cadastrar_aluno`.

### 4. Verifique o banco

Após a execução, o banco deverá apresentar a seguinte estrutura:

```text
db_Academia
│
├── tbl_Aluno
├── tbl_Professor
├── tbl_Categoria
├── tbl_Plano
├── tbl_Treino
├── tbl_Pagamento
└── tbl_Frequencia
```

---

## 📚 Conceitos praticados

Este projeto foi desenvolvido para praticar conceitos fundamentais de **Banco de Dados e SQL**, incluindo:

* Modelagem relacional;
* Criação de bancos de dados;
* Criação de tabelas;
* Chaves primárias;
* Chaves estrangeiras;
* Relacionamentos entre tabelas;
* `INSERT`;
* `SELECT`;
* `WHERE`;
* `ORDER BY`;
* `JOIN`;
* `GROUP BY`;
* `HAVING`;
* Funções de agregação;
* Subconsultas;
* `DISTINCT`;
* `LIMIT`;
* Funções SQL;
* Stored Procedures;
* Tipos `ENUM`;
* Integridade referencial.

---

## 👨‍💻 Autor

**João Victor**

Projeto desenvolvido para fins acadêmicos e de aprendizado em **Banco de Dados e SQL**.

---

## 📄 Licença

Este projeto foi desenvolvido para fins educacionais e pode ser utilizado como material de estudo.

