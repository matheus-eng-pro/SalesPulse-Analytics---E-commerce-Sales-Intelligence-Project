# ETL e Preparação dos Dados com Excel

## Projeto SalesPulse Analytics

## 1. Visão geral

Esta etapa do projeto SalesPulse Analytics teve como objetivo preparar e organizar uma base de dados de vendas referente ao período de janeiro a junho de 2026.

O trabalho foi realizado utilizando o Microsoft Excel, com foco na limpeza, padronização, transformação, anonimização e estruturação das informações.

A preparação da base foi necessária para garantir maior consistência dos dados e facilitar sua utilização nas etapas seguintes do projeto, envolvendo SQL, SQLite, DBeaver e Power BI.

## 2. Consolidação e organização da base

Inicialmente, os dados de vendas foram organizados em uma única tabela, reunindo as informações referentes aos meses de janeiro a junho de 2026.

Essa consolidação permitiu trabalhar com uma base única, facilitando a análise do desempenho comercial ao longo do período.

## 3. Tratamento de células vazias

Durante a preparação da planilha, foi realizada uma etapa de tratamento das células que estavam sem preenchimento.

O objetivo foi melhorar a consistência das informações e reduzir lacunas que poderiam prejudicar as análises posteriores.

Essa etapa faz parte do processo de limpeza de dados (Data Cleaning), contribuindo para uma base mais organizada e confiável.

## 4. Separação de data e horário

Originalmente, as informações de data e horário estavam armazenadas juntas em uma única coluna.

Para facilitar as análises temporais, foram utilizadas duas fórmulas no Excel para separar essas informações.

### 4.1. Extração da data

Fórmula utilizada:

```excel
=DATA(ESQUERDA(J2;4);EXT.TEXTO(J2;6;2);EXT.TEXTO(J2;9;2))
```

A fórmula utiliza as funções `ESQUERDA`, `EXT.TEXTO` e `DATA` para extrair o ano, o mês e o dia do campo original, convertendo as informações em um valor de data reconhecido pelo Excel.

### 4.2. Extração do horário

Fórmula utilizada:

```excel
=TEMPO(EXT.TEXTO(J2;12;2);EXT.TEXTO(J2;15;2);0)
```

A fórmula utiliza as funções `EXT.TEXTO` e `TEMPO` para extrair as horas e os minutos, criando um campo de horário independente.

### 4.3. Benefícios

A separação desses campos permite:

- Analisar as vendas por dia;
- Identificar os dias da semana com maior volume de vendas;
- Identificar os horários de maior movimentação;
- Facilitar análises temporais utilizando SQL e Power BI.

## 5. Classificação e padronização dos produtos

Foi criada uma nova coluna chamada `CATEGORIA`, utilizando uma fórmula com as funções `SE` e `CONT.SE`.

A fórmula identifica palavras-chave presentes na descrição dos produtos e atribui automaticamente uma categoria correspondente.

### 5.1. Categorias criadas

1. Massa Plástica;
2. Discos de Corte;
3. Catalisadores;
4. Thinner e Solventes;
5. Fitas Crepe;
6. Gesso;
7. Silicones e Selantes;
8. Colas e Adesivos;
9. Tintas, Corantes e Resinas;
10. Pintura e Aplicação;
11. Ferramentas e Ferragens;
12. Outros.

A categoria "Outros" foi utilizada como classificação residual para produtos que não correspondiam às condições anteriores da fórmula.

### 5.2. Lógica aplicada

A função `CONT.SE` identifica a presença de palavras-chave na descrição do produto.

A função `SE` determina qual categoria será atribuída conforme as condições estabelecidas.

A sequência das condições influencia o resultado: quando uma descrição corresponde a mais de uma condição, prevalece a primeira categoria identificada.

### 5.3. Benefícios

A categorização permite:

- Agrupar produtos semelhantes;
- Analisar o faturamento por categoria;
- Identificar os grupos de produtos com maior volume de vendas;
- Comparar o desempenho comercial entre categorias;
- Construir indicadores e gráficos mais organizados no Power BI.

## 6. Anonimização e proteção dos dados

Uma etapa importante do projeto foi a remoção de informações pessoais e identificadores dos clientes, com o objetivo de proteger a privacidade e permitir o compartilhamento da base em um projeto público de portfólio.

### 6.1. Campos removidos

Foram removidos os seguintes campos da versão anonimizada:

- ID do pedido original;
- Pedido FBS;
- Número de rastreamento;
- Nome de usuário do comprador;
- Nome do destinatário;
- Telefone;
- Endereço de entrega;
- Bairro;
- CEP.

### 6.2. Criação de identificador anonimizado

Para preservar a possibilidade de relacionar diferentes registros pertencentes ao mesmo pedido, foi criado um novo campo chamado:

`ID_PEDIDO_ANONIMIZADO`

Esse identificador substituiu o código original do pedido, mantendo a relação entre os registros sem expor diretamente o identificador utilizado na operação comercial.

### 6.3. Resultado

A versão anonimizada anteriormente preparada passou a conter 47 colunas, preservando as informações necessárias para as análises comerciais e removendo os campos pessoais e identificadores mencionados.

A anonimização foi realizada para reduzir a exposição de informações e permitir a utilização da base em um portfólio público.

Antes da publicação, a versão final deve ser revisada para verificar a ausência de dados pessoais, identificadores indiretos e informações comerciais confidenciais.

## 7. Padronização dos formatos dos dados

Foi realizada a organização dos formatos das colunas no Excel, diferenciando os campos conforme sua natureza.

Os dados foram organizados em três tipos principais:

### 7.1. Dados numéricos

Identificação dos campos que armazenam quantidades e valores utilizados em cálculos e operações matemáticas.

### 7.2. Dados monetários

Organização dos campos financeiros para facilitar a leitura e interpretação dos valores relacionados às vendas e ao faturamento.

### 7.3. Dados textuais

Organização dos campos que armazenam descrições de produtos, categorias e outras informações em formato de texto.

### 7.4. Benefícios

- Melhorar a interpretação dos dados;
- Facilitar cálculos e operações matemáticas;
- Padronizar a apresentação das informações;
- Evitar problemas relacionados à interpretação dos tipos de dados;
- Preparar a base para utilização em SQL e Power BI.

## 8. Formatação e apresentação da tabela

A tabela foi organizada buscando uma apresentação simples e funcional.

O cabeçalho foi mantido sem aplicação de cores de fundo ou destaques coloridos, priorizando uma apresentação limpa e facilitando a identificação dos campos.

Também foram consideradas a organização das colunas de data, horário e categoria, além da diferenciação dos formatos numéricos, monetários e textuais.

## 9. Preparação da base para banco de dados SQL

Após as etapas de limpeza, padronização, classificação e anonimização, a tabela foi estruturada considerando sua futura utilização em um banco de dados SQL.

O objetivo foi organizar as informações de maneira consistente, facilitando a importação e a realização de consultas.

### 9.1. Preparações realizadas

- Consolidação dos dados em uma única tabela;
- Tratamento de células vazias;
- Separação de data e horário;
- Padronização dos formatos numéricos, monetários e textuais;
- Criação da coluna de classificação dos produtos;
- Remoção de informações pessoais e identificadores;
- Criação de identificador anonimizado para os pedidos;
- Organização dos campos para facilitar sua utilização em consultas SQL.

### 9.2. Aplicações futuras

Com a base estruturada, será possível desenvolver consultas para:

- Calcular faturamento e quantidade de vendas;
- Agrupar resultados por produto e categoria;
- Analisar vendas por período e horário;
- Identificar tendências e padrões comerciais;
- Criar indicadores de desempenho;
- Preparar os dados para visualização no Power BI.

## 10. Resultado da etapa de preparação dos dados

O Microsoft Excel foi utilizado como ferramenta de preparação e transformação dos dados, permitindo organizar uma base consolidada de vendas para as próximas etapas do projeto.

O trabalho envolveu atividades de limpeza, padronização, transformação de campos, classificação de produtos, anonimização e estruturação das informações.

Essa etapa estabeleceu a base necessária para dar continuidade ao projeto utilizando SQL, SQLite, DBeaver e Power BI.

## 11. Tecnologias utilizadas

- Microsoft Excel: consolidação, limpeza, transformação e preparação dos dados.
- SQL: linguagem prevista para consultas e manipulação dos dados.
- SQLite: banco de dados para armazenamento e consulta.
- DBeaver: ferramenta para gerenciamento e execução de consultas SQL.
- Power BI: ferramenta para análise e visualização dos indicadores.
- GitHub: documentação e versionamento do projeto.

## 12. Considerações finais

A preparação dos dados foi uma etapa fundamental do projeto SalesPulse Analytics.

Mais do que organizar uma planilha, o trabalho buscou transformar dados operacionais em uma base estruturada, padronizada e adequada para análises.

O processo também considerou a proteção das informações dos clientes e a preparação dos dados para utilização em ferramentas de análise e bancos de dados.

Com essa etapa concluída, o projeto avança para a utilização de SQL, permitindo explorar os dados, desenvolver consultas analíticas e gerar informações relevantes sobre o desempenho das vendas.

