-- SISTEMATIZEI
-- 05 - Desafios de pratica (ORDER BY, JOIN, GROUP BY)
-- Rode no SSMS conectado ao banco SISTEMATIZEI.

USE SISTEMATIZEI;
GO

-- Desafio 1: clientes em ordem alfabetica de Z para A
SELECT nome, email
FROM CLIENTES
ORDER BY nome DESC;
GO

-- Desafio 2: pedidos acima de R$ 150, com o nome do cliente
SELECT c.nome, p.descricao, p.valor
FROM PEDIDOS p
JOIN CLIENTES c ON c.ID = p.cliente_id
WHERE p.valor > 150;
GO

-- Desafio 3: total gasto por cliente, do maior para o menor
SELECT c.nome, SUM(p.valor) AS total_gasto
FROM PEDIDOS p
JOIN CLIENTES c ON c.ID = p.cliente_id
GROUP BY c.nome
ORDER BY total_gasto DESC;
GO
