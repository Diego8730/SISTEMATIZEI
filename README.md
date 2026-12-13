# SISTEMATIZEI

Sistema de gestão de clientes em construção, criado como projeto de portfólio
para a minha primeira vaga como Desenvolvedor Júnior .NET.

## O que já funciona

- Banco de dados **SQL Server** chamado `SISTEMATIZEI`
- Tabela `CLIENTES` com chave primária automática:
  `ID INT IDENTITY(1,1) PRIMARY KEY`, `nome` e `email` obrigatórios (`NOT NULL`)
- CRUD básico praticado e confirmado no SSMS: `INSERT`, `SELECT`, `UPDATE` e `DELETE`

## Como rodar (SQL Server Management Studio)

1. Conecte no seu servidor SQL Server.
2. Abra e execute, nesta ordem:
   - `01-criar-banco.sql` — cria o banco, se ainda não existir
   - `02-criar-tabela-clientes.sql` — cria a tabela `CLIENTES`
   - `03-crud-clientes.sql` — exemplos de inserir, consultar, atualizar e apagar
   - `04-consultas-treino-semana2.sql` — 10 consultas de treino: `ORDER BY`, `JOIN` entre `CLIENTES` e `PEDIDOS` e `GROUP BY` com `COUNT`, `SUM` e `AVG`

## Tecnologias

- SQL Server
- C# / .NET (próxima etapa)
- Git e GitHub

## Próximos passos

- [ ] Evoluir para uma API REST em .NET conectada a este banco
- [ ] Adicionar novas tabelas e relacionamentos
- [ ] Criar a tela de cadastro de clientes
