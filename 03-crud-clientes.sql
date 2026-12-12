-- SISTEMATIZEI
-- 03 - CRUD de clientes (exemplos praticados no SSMS)
-- Atencao: rodar o INSERT de novo insere os clientes de teste outra vez.

USE SISTEMATIZEI;
GO

-- CREATE: inserir sem informar o ID (ele e gerado automaticamente)
INSERT INTO CLIENTES (nome, email)
VALUES
    ('Maria Silva', 'maria.silva@email.com'),
    ('João Santos', 'joao@email.com'),
    ('Ana Costa', 'ana@email.com'),
    ('Carlos Lima', 'carlos@email.com');
GO

-- READ: chamar a tabela e mostrar todos os clientes
SELECT ID, nome, email
FROM CLIENTES;
GO

-- READ: buscar um cliente especifico
SELECT ID, nome, email
FROM CLIENTES
WHERE ID = 1;
GO

-- UPDATE: atualizar um cliente (o WHERE diz QUAL cliente; sem ele, muda todos)
UPDATE CLIENTES
SET email = 'maria.silva@email.com'
WHERE ID = 1;
GO

-- DELETE: apagar um cliente (o WHERE diz QUAL cliente; sem ele, apaga todos)
-- Exemplo comentado para nao apagar dado sem querer:
-- DELETE FROM CLIENTES
-- WHERE ID = 3;
-- GO
