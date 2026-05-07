# Dashboard de Performance Comercial e Logística — Olist

## Sobre o Projeto

Este projeto foi desenvolvido com o objetivo de analisar dados operacionais, financeiros e logísticos do e-commerce brasileiro utilizando o dataset público **Brazilian E-commerce Dataset by Olist**, disponível no Kaggle.

A análise foi construída utilizando:

* SQL
* SQLite
* VS Code
* Power BI

O foco principal do projeto foi identificar padrões relacionados a:

* faturamento;
* comportamento regional;
* logística;
* satisfação dos clientes;
* impacto do tempo de entrega nas avaliações.

---

# Objetivos da Análise

* Analisar o faturamento total da plataforma;
* Identificar os estados com maior participação financeira;
* Calcular ticket médio dos pedidos;
* Avaliar desempenho logístico;
* Relacionar tempo de entrega e satisfação dos clientes;
* Construir um dashboard executivo e interativo no Power BI.

---

# Tecnologias Utilizadas

| Tecnologia     | Finalidade                    |
| -------------- | ----------------------------- |
| SQL            | Consultas e análises de dados |
| SQLite         | Banco de dados local          |
| VS Code        | Ambiente de desenvolvimento   |
| Power BI       | Construção do dashboard       |
| Kaggle Dataset | Fonte dos dados               |

---

# Dataset Utilizado

Dataset: **Brazilian E-commerce Public Dataset by Olist**

O dataset reúne informações reais de pedidos realizados em marketplaces brasileiros, incluindo:

* clientes;
* pedidos;
* pagamentos;
* avaliações;
* produtos;
* logística;
* fretes.

Principais tabelas utilizadas:

* customers
* orders
* order_items
* products
* payments
* reviews

---

# Estrutura do Projeto

```text
olist-ecommerce-analysis/
│
├── data/
│   └── dados_final.csv
│
├── sql/
│   ├── faturamento_total.sql
│   ├── ticket_medio.sql
│   ├── faturamento_por_estado.sql
│   ├── avaliacao_por_estado.sql
│   ├── entrega_x_avaliacao.sql
│   └── tempo_medio_entrega.sql
│
├── dashboard/
│   └── dashboard_olist.pbix
│
├── images/
│   ├── dashboard.png
│   ├── faturamento_estado.png
│   └── entrega_avaliacao.png
│
└── README.md
```

---

# Processo de Desenvolvimento

## 1. Importação e modelagem dos dados

Os dados foram importados para um banco SQLite utilizando o VS Code como ambiente principal de desenvolvimento.

Após a importação, foram realizadas:

* validação das tabelas;
* criação de consultas SQL;
* junções entre tabelas;
* cálculos de métricas financeiras e logísticas.

---

## 2. Construção da base analítica

Foi criada uma query consolidada contendo:

* pedidos;
* estado do cliente;
* valores dos produtos;
* frete;
* valor total;
* avaliações;
* tempo de entrega.

Principais joins realizados:

```sql
SELECT
o.order_id,
c.customer_state,
oi.price,
oi.freight_value,
ROUND((oi.price + oi.freight_value), 2) AS total_valor,
r.review_score,
ROUND(
JULIANDAY(o.order_delivered_customer_date) -
JULIANDAY(o.order_purchase_timestamp),
2
) AS tempo_entrega_dias
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
LEFT JOIN reviews r
ON o.order_id = r.order_id
WHERE o.order_delivered_customer_date IS NOT NULL;
```

---

## 3. Desenvolvimento do dashboard

O dashboard foi construído no Power BI contendo:

* KPIs executivos;
* análise regional;
* análise logística;
* relação entre entrega e satisfação;
* filtros interativos.

---

# Dashboard

## Visão Geral

![Dashboard](images/dashboard.png)

---

# 📌 Principais KPIs

| Métrica                | Resultado       |
| ---------------------- | --------------- |
| Faturamento Total      | R$ 15,8 milhões |
| Ticket Médio           | R$ 160,58       |
| Tempo Médio de Entrega | 12,56 dias      |
| Avaliação Média        | 4,08            |

---

# Principais Consultas SQL

## 1. Faturamento Total

```sql
SELECT
    ROUND(SUM(price), 2) AS faturamento_produtos,
    ROUND(SUM(freight_value), 2) AS total_frete,
    ROUND(SUM(price + freight_value), 2) AS faturamento_total
FROM order_items;
```

### Resultado

| Métrica  | Valor            |
| -------- | ---------------- |
| Produtos | R$ 13,59 milhões |
| Frete    | R$ 2,25 milhões  |
| Total    | R$ 15,84 milhões |

---

## 2. Ticket Médio

```sql
SELECT
    ROUND(AVG(faturamento_pedido), 2) AS ticket_medio
FROM (
    SELECT
        order_id,
        SUM(price + freight_value) AS faturamento_pedido
    FROM order_items
    GROUP BY order_id
);
```

### Resultado

| Métrica      | Valor     |
| ------------ | --------- |
| Ticket Médio | R$ 160,58 |

---

## 3. Faturamento por Estado

```sql
SELECT
    c.customer_state,
    ROUND(SUM(oi.price + oi.freight_value), 2) AS faturamento
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY c.customer_state
ORDER BY faturamento DESC;
```

---

## 4. Avaliação Média por Estado

```sql
SELECT
    c.customer_state,
    ROUND(AVG(r.review_score), 2) AS media_avaliacao
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
JOIN reviews r
    ON o.order_id = r.order_id
GROUP BY c.customer_state
ORDER BY media_avaliacao DESC;
```

---

## 5. Tempo Médio de Entrega

```sql
SELECT
    ROUND(AVG(
        JULIANDAY(o.order_delivered_customer_date) -
        JULIANDAY(o.order_purchase_timestamp)
    ), 2) AS tempo_medio_entrega
FROM orders o
WHERE o.order_delivered_customer_date IS NOT NULL;
```

---

## 6. Relação entre Entrega e Avaliação

```sql
SELECT
    r.review_score,
    ROUND(AVG(
        JULIANDAY(o.order_delivered_customer_date) -
        JULIANDAY(o.order_purchase_timestamp)
    ), 2) AS tempo_medio_entrega
FROM orders o
JOIN reviews r
    ON o.order_id = r.order_id
WHERE o.order_delivered_customer_date IS NOT NULL
GROUP BY r.review_score
ORDER BY r.review_score;
```

---

# 🔍 Principais Insights

## 1. Forte concentração de faturamento no Sudeste

O estado de São Paulo concentrou a maior parcela do faturamento da plataforma, ultrapassando R$ 5,9 milhões e superando com ampla margem os demais estados brasileiros.

Além disso, a região Sudeste apresentou predominância financeira na operação, indicando maior densidade de consumo e maturidade do e-commerce na região.

### Destaques:

| Estado | Faturamento     |
| ------ | --------------- |
| SP     | R$ 5,92 milhões |
| RJ     | R$ 2,12 milhões |
| MG     | R$ 1,85 milhão  |

---

## 2. Forte impacto logístico na operação

Os custos de frete representaram aproximadamente 14% do faturamento total da plataforma, evidenciando a relevância da logística dentro do e-commerce.

Esse resultado demonstra que eficiência operacional e distribuição possuem impacto direto na sustentabilidade financeira da operação.

---

## 3. Receita sustentada por escala operacional

Apesar da existência de pedidos superiores a R$ 13 mil, o ticket médio permaneceu em aproximadamente R$ 160.

Isso indica que o faturamento total da plataforma é sustentado principalmente pelo grande volume de pedidos e não apenas por compras de alto valor.

### Maior pedido identificado:

| Pedido       | Valor        |
| ------------ | ------------ |
| Pedido Top 1 | R$ 13.664,08 |

---

## 4. Relação direta entre entrega e satisfação dos clientes

Foi identificada forte correlação entre tempo de entrega e avaliação dos consumidores.

| Nota | Tempo Médio de Entrega |
| ---- | ---------------------- |
| ⭐ 1  | 21,31 dias             |
| ⭐ 2  | 16,66 dias             |
| ⭐ 3  | 14,26 dias             |
| ⭐ 4  | 12,31 dias             |
| ⭐ 5  | 10,69 dias             |

Os dados demonstram que maiores tempos de entrega estão diretamente associados à redução da satisfação dos clientes.

Esse foi o principal insight identificado no projeto.

---

## 5. São Paulo combinou escala e satisfação

Além de liderar o faturamento nacional, São Paulo apresentou avaliações médias elevadas.

Isso sugere equilíbrio entre:

* escala operacional;
* eficiência logística;
* experiência do cliente.

---

## 6. Diferenças regionais na experiência do consumidor

Estados com menor volume operacional apresentaram, em alguns casos, avaliações superiores à média nacional.

Isso pode indicar:

* menor complexidade logística;
* melhor capacidade operacional local;
* menor pressão de demanda.

---

#  Visualizações Desenvolvidas

##  Faturamento por Estado

Análise da distribuição regional do faturamento da plataforma.

![Faturamento por Estado](images/faturamento_estado.png)

---

##  Tempo Médio de Entrega x Avaliação

Visualização da relação entre eficiência logística e satisfação dos clientes.

![Entrega x Avaliação](images/entrega_avaliacao.png)

---

#  Principais Aprendizados

Durante o desenvolvimento deste projeto foram aplicados conhecimentos de:

* SQL para análise de dados;
* JOINs e agregações;
* modelagem analítica;
* construção de KPIs;
* storytelling com dados;
* visualização no Power BI;
* interpretação operacional de métricas de negócio.

Além do desenvolvimento técnico, o projeto permitiu compreender como indicadores logísticos impactam diretamente a experiência do consumidor dentro do e-commerce.

---

#  Como Executar o Projeto

## 1. Clone o repositório

```bash
git clone https://github.com/seu-usuario/olist-ecommerce-analysis.git
```

---

## 2. Abra o projeto no VS Code

---

## 3. Execute as consultas SQL

As queries estão disponíveis na pasta:

```text
sql/
```

---

## 4. Abra o dashboard no Power BI

Arquivo:

```text
dashboard/dashboard_olist.pbix
```

---

# 📚 Fonte dos Dados

Dataset utilizado:

Brazilian E-commerce Public Dataset by Olist

Disponível em:

[https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

---

# Autor

Projeto desenvolvido por Samuel Freire como estudo prático de análise de dados utilizando SQL, SQLite e Power BI.

