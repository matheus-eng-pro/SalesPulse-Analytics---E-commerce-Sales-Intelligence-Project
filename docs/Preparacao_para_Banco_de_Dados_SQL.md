# Preparação dos Dados para Banco de Dados SQL

## Projeto SalesPulse Analytics

## 1. Objetivo

Esta etapa teve como objetivo preparar a base de vendas, inicialmente organizada no Microsoft Excel, para sua posterior importação e utilização em um banco de dados relacional.

O processo envolveu a organização dos campos, padronização dos tipos de dados, tratamento das informações e estruturação da tabela, considerando sua utilização em consultas SQL.

## 2. Estruturação e organização dos dados

A tabela foi organizada para facilitar a interpretação dos campos e sua conversão para uma estrutura compatível com bancos de dados.

Foram considerados os seguintes aspectos:

- Organização dos registros em uma tabela consolidada;
- Padronização dos nomes e identificação das colunas;
- Separação das informações de data e horário;
- Diferenciação entre campos numéricos, monetários e textuais;
- Organização dos campos de identificação dos pedidos;
- Criação de uma coluna de classificação dos produtos.

## 3. Tratamento dos campos temporais

Os campos de data e horário, originalmente armazenados juntos, foram separados em duas colunas independentes.

Foram utilizadas fórmulas do Excel para converter as informações em campos específicos de data e hora.

Essa transformação facilita consultas temporais, agrupamentos por período e análises de comportamento das vendas.

## 4. Padronização dos tipos de dados

Os campos foram organizados considerando suas respectivas características:

- **Numéricos:** quantidades e valores utilizados em cálculos;
- **Monetários:** valores financeiros relacionados às vendas;
- **Textuais:** descrições de produtos, categorias e demais informações descritivas;
- **Temporais:** datas e horários das operações.

Essa diferenciação é importante para evitar problemas de interpretação durante a importação para o banco de dados.

## 5. Classificação dos produtos

Foi criada uma coluna denominada `CATEGORIA`, utilizando funções do Excel para identificar palavras-chave nas descrições dos produtos.

A classificação permite agrupar produtos semelhantes e facilita futuras consultas SQL por categoria, faturamento e quantidade comercializada.

## 6. Tratamento de informações ausentes

Foi realizada uma etapa de tratamento das células vazias, buscando melhorar a consistência e a organização dos registros.

O preenchimento dessas células fez parte da preparação da base para reduzir lacunas nas informações utilizadas nas análises.

## 7. Anonimização e proteção das informações

Foram removidos campos que continham informações pessoais dos clientes e identificadores operacionais.

Também foi criado o campo `ID_PEDIDO_ANONIMIZADO`, preservando a possibilidade de relacionar registros pertencentes ao mesmo pedido sem utilizar seu identificador original.

Essa etapa teve como finalidade reduzir a exposição de informações e preparar uma versão adequada para utilização no portfólio.

## 8. Preparação para importação

Após as transformações realizadas no Excel, a tabela foi organizada considerando sua futura importação para o SQLite.

A preparação buscou facilitar:

- A identificação das colunas;
- O reconhecimento dos tipos de dados;
- A importação dos registros;
- A execução de consultas SQL;
- A utilização dos dados em análises posteriores.

## 9. Próxima etapa: utilização do SQL

Com a base preparada, o projeto avança para a utilização do SQLite, com gerenciamento pelo DBeaver.

Nessa etapa serão realizadas a importação, a validação da estrutura da tabela e a execução de consultas SQL para explorar as informações comerciais.

## 10. Resultado esperado

Disponibilizar uma base estruturada, organizada e preparada para armazenamento em banco de dados, permitindo realizar consultas, cruzamentos e análises sobre o desempenho das vendas.

