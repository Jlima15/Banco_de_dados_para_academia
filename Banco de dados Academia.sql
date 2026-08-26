Create database db_Academia;
Use db_Academia;

-- Criação das Tabelas

Create table tbl_Aluno(
id_Aluno int auto_increment Primary key,
Nome_Aluno varchar(50) not null,
CPF_Aluno varchar(15) not null unique,
Email_Aluno varchar(50) not null,
Tel_Aluno varchar(20) not null,
DataNascimento_Aluno date not null,
CEP_Aluno varchar(10) not null,
Cidade varchar(50) not null
);

Create table tbl_Professor(
id_Prof int auto_increment Primary key,
Nome_Prof varchar(50) not null,
CPF_Prof varchar(15) not null unique,
Tel_Prof varchar(15) not null,
Email_Prof varchar(50) not null,
CREF varchar(20) not null
);

Create table tbl_Categoria(
id_Categoria int auto_increment Primary key,
Nome_Cat varchar(20) not null
);

Create table tbl_Plano(
id_Plano int auto_increment Primary key,
Nome_Plano varchar(30) not null,
Preco_Plano decimal(10,2) not null,
Vigencia_Plano varchar(15) not null,
Beneficios text not null,
id_Categoria int,

foreign key (id_Categoria) references tbl_Categoria(id_Categoria)
);

Create table tbl_Treino(
id_Treino int auto_increment Primary key,
id_Aluno int,
id_Prof int,
Data_Criacao date not null,
Objetivo varchar(100) not null,
Divisao varchar(50) not null,

foreign key(id_Aluno) references tbl_Aluno(id_Aluno),
foreign key(id_Prof) references tbl_Professor(id_Prof)
);

Create table tbl_Pagamento(
id_Pagamento int auto_increment Primary key,
id_Aluno int,
id_Plano int,
Data_Vencimento date not null,
Data_Pagamento date,
Valor decimal (10,2) not null,
Forma_Pagamento enum('Pix', 'Cartão', 'Boleto', 'Dinheiro'),
Status_Pagamento enum ('Pago', 'Pendente', 'Vencido'),

foreign key(id_Aluno) references tbl_Aluno (id_Aluno),
foreign key(id_Plano) references tbl_Plano (id_Plano)
);

Create table tbl_Frequencia(
id_Freq int auto_increment Primary key,
id_Aluno int,
Data_Hora_Checkin datetime not null,

foreign key (id_Aluno) references tbl_Aluno (id_Aluno)
);

-- Populando as tabelas

INSERT INTO tbl_Aluno (Nome_Aluno, CPF_Aluno, Email_Aluno, Tel_Aluno, DataNascimento_Aluno, CEP_Aluno, Cidade) VALUES 
('João Lima', '123.456.789-00', 'joao@gmail.com', '61999990001', '2005-03-15', '72000-000', 'Brasilia'), 
('Mariana Souza', '987.654.321-00', 'mariana@gmail.com', '61999990002', '2001-08-22', '72010-000', 'Brasilia'), 
('Carlos Henrique', '456.789.123-00', 'carlos@gmail.com', '61999990003', '1999-11-05', '72020-000', 'Taguatinga'), 
('Fernanda Alves', '741.852.963-00', 'fernanda@gmail.com', '61999990004', '2003-01-10', '72030-000', 'Ceilandia'), 
('Lucas Martins', '159.357.258-00', 'lucas@gmail.com', '61999990005', '1998-06-18', '72040-000', 'Guara');

INSERT INTO tbl_Professor (Nome_Prof, CPF_Prof, Tel_Prof, Email_Prof, CREF) VALUES 
('Ricardo Mendes', '111.222.333-00', '61988880001', 'ricardo@academia.com', 'CREF12345'), 
('Patricia Lima', '444.555.666-00', '61988880002', 'patricia@academia.com', 'CREF67890'), 
('Bruno Silva', '777.888.999-00', '61988880003', 'bruno@academia.com', 'CREF54321');

INSERT INTO tbl_Categoria (Nome_Cat) VALUES 
('Musculacao'), 
('Lutas'), 
('Funcional');

INSERT INTO tbl_Plano (Nome_Plano, Preco_Plano, Vigencia_Plano, Beneficios, id_Categoria) VALUES 
('Plano Basico', 89.90, 'Mensal', 'Acesso a musculacao', 1), 
('Plano Premium', 149.90, 'Mensal', 'Acesso total + avaliacao fisica', 1), 
('Plano de Lutas Básico', 120.00, 'Mensal', 'Aulas de luta 2x por semana', 2), 
('Plano Funcional', 99.90, 'Mensal', 'Treinamento funcional completo', 3);

INSERT INTO tbl_Treino (id_Aluno, id_Prof, Data_Criacao, Objetivo, Divisao) VALUES 
(1, 1, '2026-05-01', 'Hipertrofia', 'ABC'), 
(2, 2, '2026-05-03', 'Emagrecimento', 'AB'), 
(3, 1, '2026-05-05', 'Condicionamento', 'ABC'), 
(4, 3, '2026-05-06', 'Hipertrofia', 'ABCD'), 
(5, 2, '2026-05-07', 'Emagrecimento', 'ABC');

INSERT INTO tbl_Pagamento (id_Aluno, id_Plano, Data_Vencimento, Data_Pagamento, Valor, Forma_Pagamento, Status_Pagamento) VALUES 
(1, 1, '2026-05-10', '2026-05-08', 89.90, 'Pix', 'Pago'), 
(2, 2, '2026-05-10', '2026-05-09', 149.90, 'Cartão', 'Pago'), 
(3, 3, '2026-05-10', NULL, 120.00, 'Boleto', 'Pendente'),
(4, 1, '2026-05-10', NULL, 89.90, 'Pix', 'Vencido'), 
(5, 4, '2026-05-10', '2026-05-07', 99.90, 'Dinheiro', 'Pago');

INSERT INTO tbl_Frequencia (id_Aluno, Data_Hora_Checkin) VALUES 
(1, '2026-05-20 18:30:00'), 
(1, '2026-05-21 18:35:00'), 
(2, '2026-05-20 19:00:00'), 
(3, '2026-05-19 17:45:00'), 
(4, '2026-05-18 20:10:00'), 
(5, '2026-05-20 18:00:00'), 
(5, '2026-05-21 18:05:00');

-- CONSULTAS BÁSICAS

-- 1. Listar todos os alunos cadastrados no sistema.
Select * 
from tbl_Aluno;

-- 2. Mostrar apenas o nome e telefone dos alunos.
Select Nome_Aluno, Tel_Aluno
from tbl_Aluno;

-- 3. Listar todos os professores cadastrados.
Select * 
from tbl_Professor;

-- 4. Mostrar os planos disponíveis com nome, preço e vigência.
Select Nome_Plano, Preco_Plano, Vigencia_Plano
from tbl_Plano;

-- 5. Buscar alunos que pertencem a uma cidade específica.
Select *
from tbl_Aluno
where Cidade = 'Brasilia';

-- 6. Mostrar todos os pagamentos com status “Pendente”.
Select *
from tbl_Pagamento
where Status_Pagamento = 'Pendente';

-- 7. Mostrar todos os pagamentos com status “Vencido”.
Select *
from tbl_Pagamento
where Status_Pagamento = 'Vencido';

-- 8. Listar exercícios que possuem carga acima de um determinado valor.
Select * 
from tbl_Plano
where Preco_Plano > 90;

-- 9. Mostrar os alunos ordenados em ordem alfabética.
Select *
from tbl_Aluno
order by Nome_Aluno ASC;

-- 10. Mostrar os professores ordenados pelo nome.
Select *
from tbl_Professor
order by Nome_Prof Asc;


-- CONSULTAS INTERMEDIÁRIAS

-- 1. Mostrar o nome de cada aluno juntamente com o objetivo e a divisão do seu treino.
SELECT Nome_Aluno, Objetivo, Divisao
FROM tbl_Aluno
JOIN tbl_Treino
ON tbl_Aluno.id_Aluno = tbl_Treino.id_Aluno;

-- 2. Mostrar o nome do professor responsável por cada treino e o objetivo desse treino.
Select Nome_Prof As Professor, Nome_Aluno As Aluno, Objetivo
from tbl_treino
join tbl_Aluno
on tbl_Treino.id_Aluno = tbl_Aluno.id_Aluno
join tbl_Professor
on tbl_Treino.id_Prof = tbl_Professor.id_Prof;

-- 3. Exibir os pagamentos mostrando o nome do aluno, o plano contratado e o valor pago.
Select Nome_Aluno As Aluno, Nome_Plano As Plano, Valor As Valor_pago
from tbl_Pagamento
join tbl_Aluno
on tbl_Aluno.id_ALuno = tbl_Pagamento.id_Aluno
join tbl_Plano
on tbl_Plano.id_Plano = tbl_Pagamento.id_Plano;

-- 4. Contar quantos alunos existem em cada cidade.
Select Cidade, count(*) As Quantidade_Alunos
from tbl_Aluno
group by Cidade;

-- 5. Contar quantos alunos estão vinculados a cada professor.
Select Nome_Prof, COUNT(*) AS Quantidade_Alunos
from tbl_Professor
join tbl_Treino
on tbl_treino.id_Prof = tbl_Professor.id_prof
group by Nome_Prof;

-- 6. Calcular o valor total recebido pela academia considerando apenas os pagamentos com status "Pago".
Select SUM(Valor) AS Total_Recebido
from tbl_Pagamento
where Status_Pagamento = 'Pago';

-- 7. Calcular a média de preço dos planos cadastrados.
Select  ROUND(AVG(Preco_Plano), 3) As Media_Precos
from tbl_Plano;

-- 8. Mostrar quantos registros de frequência (check-ins) cada aluno possui.
Select Nome_Aluno, COUNT(*) AS Quantidade_Checkins
from tbl_Aluno
join tbl_Frequencia
on tbl_Aluno.id_Aluno = tbl_Frequencia.id_Aluno
group by Nome_Aluno;

-- CONSULTAS AVANÇADAS

-- 1. Mostrar o professor que possui a maior quantidade de alunos vinculados.
Select Nome_Prof, COUNT(*) As Quantidade_Alunos
from tbl_Professor
join tbl_treino
on tbl_Professor.id_Prof = tbl_Treino.id_Prof
group by Nome_Prof
order by Quantidade_Alunos Desc;

-- 2. Mostrar o plano mais contratado pelos alunos.
Select Nome_Plano, COUNT(*) As Quantidade_Contratacoes
from tbl_Pagamento
join tbl_Plano
on tbl_Pagamento.id_Plano = tbl_Plano.id_Plano
group by Nome_Plano
order by Quantidade_Contratacoes DESC;
 
-- 3. Mostrar os alunos que realizaram mais de 1 check-in na academia.
Select Nome_Aluno, COUNT(*) AS Quantidade_Checkins
from tbl_Aluno
join tbl_Frequencia
on tbl_Aluno.id_Aluno = tbl_Frequencia.id_Aluno
group by Nome_Aluno
having COUNT(*) > 1;

-- 4. Mostrar os planos cujo preço está acima da média de preço de todos os planos cadastrados.
Select Nome_Plano, Preco_Plano
from tbl_Plano
where Preco_Plano > (
    Select AVG(Preco_Plano)
    from tbl_Plano
);

-- 5. Mostrar os alunos que possuem pelo menos um pagamento pendente.
Select DISTINCT Nome_Aluno
from tbl_Aluno
join tbl_Pagamento
on tbl_Aluno.id_Aluno = tbl_Pagamento.id_Aluno
where Status_Pagamento = 'Pendente';

-- 6. Mostrar a cidade que possui o maior número de alunos cadastrados.
Select Cidade, COUNT(*) AS Quantidade_Alunos
from tbl_Aluno
group by Cidade
order by Quantidade_Alunos Desc
limit 1;

-- 7. Mostrar os professores que possuem mais de um aluno vinculado.
Select Nome_Prof, COUNT(*) As Quantidade_Alunos
from tbl_Professor
join tbl_Treino
on tbl_professor.id_Prof = tbl_treino.id_Prof
group by Nome_Prof
having COUNT(*) > 1;


-- 8. Recalcula status com base nas datas (Function)
DELIMITER $$

CREATE FUNCTION fn_status_pagamento(
    p_data_pagamento DATE,
    p_data_vencimento DATE
)
RETURNS VARCHAR(10)
DETERMINISTIC
BEGIN
    IF p_data_pagamento IS NOT NULL THEN
        RETURN 'Pago';
    ELSEIF CURDATE() > p_data_vencimento THEN
        RETURN 'Vencido';
    ELSE
        RETURN 'Pendente';
    END IF;
END$$

DELIMITER ;

SELECT Nome_Aluno, fn_status_pagamento(Data_Pagamento, Data_Vencimento) AS Status
FROM tbl_Pagamento
JOIN tbl_Aluno USING(id_Aluno);

-- 9. Insere um novo aluno no sistema (Procedure)
DELIMITER $$

CREATE PROCEDURE sp_cadastrar_aluno(
    p_nome       VARCHAR(50),
    p_cpf        VARCHAR(15),
    p_email      VARCHAR(50),
    p_tel        VARCHAR(20),
    p_nascimento DATE,
    p_cep        VARCHAR(10),
    p_cidade     VARCHAR(50)
)
BEGIN
    INSERT INTO tbl_Aluno (
        Nome_Aluno, CPF_Aluno, Email_Aluno,
        Tel_Aluno, DataNascimento_Aluno, CEP_Aluno, Cidade
    )
    VALUES (
        p_nome, p_cpf, p_email,
        p_tel, p_nascimento, p_cep, p_cidade
    );

    SELECT LAST_INSERT_ID() AS id_novo_aluno;
END$$

DELIMITER ;

CALL sp_cadastrar_aluno(
    'Ana Paula',        -- Nome
    '321.654.987-00',   -- CPF
    'ana@gmail.com',    -- Email
    '61999990006',      -- Telefone
    '2000-04-20',       -- Data de nascimento
    '72050-000',        -- CEP
    'Brasilia'          -- Cidade
);