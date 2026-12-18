# Análise Exploratória de Dados (EDA) – SalesPulse Analytics

## 1. Objetivo

Realizar uma análise exploratória dos dados de vendas da Shopee, utilizando Python, com o objetivo de identificar padrões comerciais, avaliar o desempenho das vendas e extrair informações relevantes para a tomada de decisões.

## 2. Base de dados

A análise foi realizada utilizando o banco de dados `VENDAS_SHOPEE_FORMATADO.db`, previamente tratado, padronizado e anonimizado na etapa de preparação dos dados.

- Registros: 3.960
- Colunas: 55
- Tabela principal: `vendas`
- Período analisado: janeiro a junho.

## 3. Tecnologias e bibliotecas

- Python
- Google Colab
- SQLite
- Pandas
- NumPy
- Matplotlib

## 4. Etapas desenvolvidas

### 4.1. Análise da estrutura dos dados
- Importação dos dados do SQLite.
- Verificação da estrutura e dimensões da base.
- Análise dos tipos de dados.
- Identificação de valores ausentes e registros duplicados.
- Verificação dos status dos pedidos.

### 4.2. Indicadores comerciais
Cálculo dos principais indicadores de desempenho:

- Faturamento total.
- Quantidade de pedidos.
- Total de unidades vendidas.
- Ticket médio.
- Faturamento mensal.

### 4.3. Análise de desempenho
- Evolução do faturamento ao longo dos meses.
- Desempenho dos produtos.
- Faturamento por categoria.
- Distribuição das vendas por dia da semana.
- Distribuição das vendas por horário.

### 4.4. Visualização de dados

Criação de gráficos utilizando Matplotlib para facilitar a interpretação dos indicadores e identificar padrões no comportamento das vendas.

## 5. Principais resultados

O faturamento total identificado na análise foi de **R$ 75.266,86**, considerando os pedidos concluídos.

As análises permitiram observar o comportamento comercial da operação, identificar produtos e categorias relevantes e avaliar a distribuição temporal das vendas.

## 6. Arquivos gerados

Os resultados foram exportados em arquivos CSV para utilização nas próximas etapas do projeto:

- `indicadores_gerais.csv`
- `faturamento_mensal.csv`
- `faturamento_por_categoria.csv`
- `ranking_produtos.csv`
- `vendas_por_dia.csv`
- `vendas_por_horario.csv`
- `classificacao_abc.csv`

## 7. Próximas etapas

Os resultados da análise exploratória servirão de base para análises estatísticas, identificação de tendências, classificação ABC de produtos e desenvolvimento de dashboards interativos no Power BI.

---

**Projeto:** SalesPulse Analytics – E-commerce Sales Intelligence Project

**Etapa:** Análise Exploratória de Dados (EDA)

**Tecnologias:** Python | Pandas | NumPy | Matplotlib | SQLite
