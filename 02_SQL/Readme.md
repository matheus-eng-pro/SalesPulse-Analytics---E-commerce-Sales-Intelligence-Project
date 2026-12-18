# Análise de Dados com SQL – SalesPulse Analytics

## 1. Objetivo

Nesta etapa do projeto SalesPulse Analytics, foi utilizado SQL por meio do SQLite para consultar, organizar e analisar os dados de vendas tratados anteriormente no Excel.

O objetivo foi extrair indicadores comerciais, identificar o desempenho dos produtos e compreender o comportamento das vendas ao longo do período analisado.

## 2. Ambiente e tecnologias

- Banco de dados: SQLite
- Ferramenta: DB Browser for SQLite
- Linguagem: SQL
- Tabela principal: `vendas`

## 3. Estrutura dos dados

As consultas foram realizadas sobre a tabela `vendas`, utilizando campos como:

- `mes_origem`: mês de referência da venda.
- `id_do_pedido`: identificador anonimizado do pedido.
- `quantidade`: quantidade de produtos vendidos.
- `subtotal_do_produto`: valor do subtotal dos produtos.
- `status_do_pedido`: situação do pedido.
- `no_de_referencia_do_sku_principal`: identificação do SKU.
- `categoria`: categoria comercial do produto.
- `nome_do_produto`: descrição do produto.

## 4. Consultas e análises desenvolvidas

### 4.1. Indicadores mensais de vendas

Desenvolvimento de consultas para calcular:

- Quantidade de pedidos distintos.
- Total de unidades vendidas.
- Faturamento mensal.
- Ticket médio por pedido.
- Comparação do desempenho entre janeiro e junho.

Foram considerados os pedidos com status `Concluído`.

### 4.2. Análise de faturamento

Criação de consultas para apurar o faturamento por período, incluindo a análise específica do mês de junho.

### 4.3. Ranking de produtos

Desenvolvimento de consultas para identificar os produtos de melhor desempenho, considerando:

- Quantidade de pedidos.
- Unidades comercializadas.
- Faturamento por produto.
- Desempenho por SKU.
- Desempenho por categoria.

Os resultados foram organizados em ordem decrescente de faturamento.

## 5. Organização dos arquivos

As consultas SQL foram organizadas em arquivos independentes para facilitar a manutenção, reutilização e documentação do projeto.

Principais arquivos:

- `Indicadores_mensais.sql`
- `faturamento_junho.sql`
- `ranking_produtos.sql`

## 6. Resultados e aplicações

A utilização do SQL permitiu transformar os registros operacionais de vendas em informações relevantes para análise comercial.

Os resultados extraídos serviram de base para:

- Análise de desempenho mensal.
- Identificação dos produtos mais vendidos.
- Avaliação do faturamento.
- Análise do ticket médio.
- Preparação de dados para análises estatísticas em Python.
- Desenvolvimento de dashboards no Power BI.

## 7. Próximas etapas

Com a extração e organização dos indicadores em SQL, o projeto avança para a utilização do Python, com foco em análise exploratória, estatística, classificação ABC e identificação de tendências.

Posteriormente, os resultados serão utilizados na construção de dashboards interativos no Power BI.

---

**Projeto:** SalesPulse Analytics – E-commerce Sales Intelligence Project

**Tecnologias:** Excel | SQLite | SQL | Python | Power BI
