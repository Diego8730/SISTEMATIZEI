-- SISTEMATIZEI
-- 01 - Criar o banco de dados (rode uma vez no SSMS, conectado ao servidor)
-- Se o banco ja existir, este script nao faz nada e nao apaga dados.

IF DB_ID('SISTEMATIZEI') IS NULL
BEGIN
    CREATE DATABASE SISTEMATIZEI;
END
GO

USE SISTEMATIZEI;
GO
