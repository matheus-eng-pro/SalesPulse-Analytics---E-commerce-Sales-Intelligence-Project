# Análise Estatística — SalesPulse Analytics

## Objetivo
Investigar o comportamento das vendas por meio de técnicas estatísticas, identificando padrões, relações entre variáveis, dispersões e possíveis valores atípicos na base de dados do e-commerce.

## Base de dados
- 3.960 registros de itens vendidos.
- 55 colunas.
- 3.503 registros com status de pedido concluído, utilizados como base principal da análise.

## Técnicas utilizadas
- Estatística descritiva: média, mediana, desvio padrão e quartis.
- Análise de distribuição de preços e valores.
- Identificação de valores atípicos pelo método IQR.
- Correlação de Spearman.
- Análise da relação entre frete, desconto e subtotal.
- Comparação entre preço original e preço acordado.

## Principais resultados

- O preço acordado apresentou mediana de R$ 16,90.
- Foram identificados 255 registros com preços classificados como valores atípicos pelo método IQR.
- A correlação entre preço acordado e subtotal foi muito forte (ρ = 0,94), relação esperada pela composição matemática do subtotal.
- A correlação entre frete estimado e desconto de frete também foi muito forte (ρ = 0,9434).
- A relação entre frete estimado e subtotal foi positiva, porém fraca (ρ = 0,1118).
- Aproximadamente 88,87% dos registros analisados apresentaram desconto de frete equivalente ao valor estimado.

## Ferramentas utilizadas
- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- SciPy
- Statsmodels
- Google Colab

## Conclusão
A análise estatística permitiu compreender melhor a distribuição dos valores, identificar registros extremos e avaliar associações entre variáveis comerciais e logísticas.

Os resultados também evidenciaram a importância de validar o significado das colunas antes de realizar interpretações comerciais. Valores atípicos não foram considerados automaticamente erros, pois muitos estavam associados a kits, pacotes e quantidades maiores.

**Observação:** as correlações identificadas representam associações estatísticas, não relações de causa e efeito. Os resultados financeiros também devem ser interpretados considerando possíveis devoluções, reembolsos e limitações dos campos exportados.

---

Projeto desenvolvido como parte do portfólio SalesPulse Analytics — E-commerce Sales Intelligence Project.
