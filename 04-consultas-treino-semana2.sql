-- SISTEMATIZEI
-- 04 - Consultas de treino (Semana 2: ORDER BY, JOIN, GROUP BY)
-- Rode no SSMS conectado ao banco SISTEMATIZEI, depois dos scripts 01 a 03.
-- Pode rodar mais de uma vez: a tabela PEDIDOS e os pedidos de teste
-- so sao criados se ainda nao existirem.

USE SISTEMATIZEI;
GO

-- ============================================================
-- Preparacao: tabela PEDIDOS ligada a CLIENTES
-- cliente_id guarda o ID do cliente dono do pedido.
-- REFERENCES CLIENTES(ID) = chave estrangeira: o SQL Server
-- nao deixa criar pedido para um cliente que nao existe.
-- ============================================================
IF OBJECT_ID('PEDIDOS', 'U') IS NULL
BEGIN
    CREATE TABLE PEDIDOS(
        ID INT IDENTITY(1,1) PRIMARY KEY,
        cliente_id INT NOT NULL REFERENCES CLIENTES(ID),
        descricao VARCHAR(200) NOT NULL,
        valor DECIMAL(10,2) NOT NULL
    );
END;
GO

-- Pedidos de teste (so insere se a tabela estiver vazia).
-- O cliente e buscado pelo e-mail, para nao depender do numero do ID.
IF NOT EXISTS (SELECT 1 FROM PEDIDOS)
BEGIN
    INSERT INTO PEDIDOS (cliente_id, descricao, valor)
    SELECT MIN(ID), 'Plano mensal', 199.90 FROM CLIENTES WHERE email = 'maria.silva@email.com' HAVING MIN(ID) IS NOT NULL
    UNION ALL
    SELECT MIN(ID), 'Suporte extra', 49.90 FROM CLIENTES WHERE email = 'maria.silva@email.com' HAVING MIN(ID) IS NOT NULL
    UNION ALL
    SELECT MIN(ID), 'Plano mensal', 199.90 FROM CLIENTES WHERE email = 'joao@email.com' HAVING MIN(ID) IS NOT NULL
    UNION ALL
    SELECT MIN(ID), 'Instalacao', 299.00 FROM CLIENTES WHERE email = 'ana@email.com' HAVING MIN(ID) IS NOT NULL;
END;
GO

-- ============================================================
-- As 10 consultas de treino
-- ============================================================

-- 1) ORDER BY: clientes em ordem alfabetica
SELECT ID, nome, email
FROM CLIENTES
ORDER BY nome;
GO

-- 2) WHERE + ORDER BY: clientes cujo nome comeca com a letra M
SELECT ID, nome, email
FROM CLIENTES
WHERE nome LIKE 'M%'
ORDER BY nome DESC;
GO

-- 3) COUNT: quantos clientes existem no total
SELECT COUNT(*) AS total_clientes
FROM CLIENTES;
GO

-- 4) JOIN: cada pedido junto com o nome do cliente dono dele
--    ON diz como as duas tabelas se ligam: PEDIDOS.cliente_id = CLIENTES.ID
SELECT p.ID AS pedido, c.nome AS cliente, p.descricao, p.valor
FROM PEDIDOS p
JOIN CLIENTES c ON c.ID = p.cliente_id
ORDER BY p.ID;
GO

-- 5) LEFT JOIN: todos os clientes, mesmo os que ainda nao tem pedido
--    Quem nao tem pedido aparece com NULL nas colunas do pedido
SELECT c.nome AS cliente, p.descricao, p.valor
FROM CLIENTES c
LEFT JOIN PEDIDOS p ON p.cliente_id = c.ID
ORDER BY c.nome;
GO

-- 6) GROUP BY + COUNT: quantos pedidos cada cliente fez
SELECT c.nome AS cliente, COUNT(p.ID) AS qtd_pedidos
FROM CLIENTES c
LEFT JOIN PEDIDOS p ON p.cliente_id = c.ID
GROUP BY c.nome
ORDER BY qtd_pedidos DESC;
GO

-- 7) GROUP BY + SUM: quanto cada cliente ja gastou no total
--    COALESCE troca o NULL (cliente sem pedido) por 0
SELECT c.nome AS cliente, COALESCE(SUM(p.valor), 0) AS total_gasto
FROM CLIENTES c
LEFT JOIN PEDIDOS p ON p.cliente_id = c.ID
GROUP BY c.nome
ORDER BY total_gasto DESC;
GO

-- 8) AVG, SUM, MIN e MAX: resumo dos valores dos pedidos
SELECT
    COUNT(*) AS qtd_pedidos,
    SUM(valor) AS total,
    AVG(valor) AS media,
    MIN(valor) AS menor,
    MAX(valor) AS maior
FROM PEDIDOS;
GO

-- 9) GROUP BY + HAVING: so os clientes com mais de 1 pedido
--    HAVING filtra DEPOIS do agrupamento (o WHERE filtra antes)
SELECT c.nome AS cliente, COUNT(p.ID) AS qtd_pedidos
FROM CLIENTES c
JOIN PEDIDOS p ON p.cliente_id = c.ID
GROUP BY c.nome
HAVING COUNT(p.ID) > 1;
GO

-- 10) TOP + GROUP BY + ORDER BY: os 3 clientes que mais gastaram
SELECT TOP 3 c.nome AS cliente, SUM(p.valor) AS total_gasto
FROM CLIENTES c
JOIN PEDIDOS p ON p.cliente_id = c.ID
GROUP BY c.nome
ORDER BY total_gasto DESC;
GO
