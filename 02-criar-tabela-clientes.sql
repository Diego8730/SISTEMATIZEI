-- SISTEMATIZEI
-- 02 - Criar a tabela CLIENTES
-- ID automatico: o SQL Server gera 1, 2, 3... sozinho (IDENTITY)
-- PRIMARY KEY: impede ID repetido ou vazio

USE SISTEMATIZEI;
GO

CREATE TABLE CLIENTES(
    ID INT IDENTITY(1,1) PRIMARY KEY,
    nome VARCHAR(200) NOT NULL,
    email VARCHAR(100) NOT NULL
);
GO
