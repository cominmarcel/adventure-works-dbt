# adventure-works-dbt
Projeto de certificação em Analytics Engineering da Indicium. Modelagem dimensional da Adventure Works utilizando dbt e Databricks.

Este repositório contém a solução para o desafio técnico de Analytics Engineering da Indicium. O objetivo do projeto é construir uma infraestrutura de dados moderna (Modern Data Stack) utilizando **dbt (data build tool)** para transformar os dados brutos do ERP *Adventure Works* em um modelo dimensional (Star Schema) otimizado para o consumo de ferramentas de BI e análises de negócio.

## Arquitetura e Modelagem de Dados

O projeto foi estruturado seguindo as melhores práticas de Engenharia de Analytics e a metodologia Kimball. A pipeline de transformação foi dividida em três camadas lógicas principais:

1. **Staging (`stg_`):** 
   - Camada de extração 1:1 com as fontes (`sources`). 
   - Foco na padronização de nomenclaturas (snake_case), tipagem de dados e aplicação de testes básicos de integridade (`unique`, `not_null`).
   
2. **Intermediate (`int_`):**
   - Camada de regras de negócio e joins complexos. 
   - Onde ocorreu o tratamento de granularidade, como a criação de chaves substitutas e a resolução de relacionamentos (ex: junção de clientes físicos e lojas em uma única base, construção de tabelas ponte N:N).

3. **Marts (`dim_` e `fct_`):**
   - Modelagem dimensional final voltada para o usuário de negócios.
   - **Tabelas de Dimensão:** `dim_clientes`, `dim_produtos`, `dim_localidades`, `dim_datas`, `dim_cartao`, `dim_motivo_vendas`.
   - **Tabela de Fatos:** `fct_vendas` (granularidade no nível do item do pedido).
   - **Tabela Ponte:** `bridge_motivo_venda` (resolução do relacionamento N:N entre pedidos e motivos de venda).

## Governança e Qualidade de Dados (Testes)

Para garantir a confiabilidade dos dados e evitar que anomalias cheguem aos dashboards, o projeto conta com uma suíte robusta de testes:

- **Testes de Source:** Validação da integridade dos dados brutos recebidos.
- **Primary Keys (PKs):** Testes de `unique` e `not_null` aplicados em todas as Staging e Tabelas de Dimensão/Fato.
- **Foreign Keys (FKs):** Uso do pacote `dbt_utils.relationships_where` na camada Marts para garantir a integridade referencial do Star Schema (evitando chaves órfãs na Tabela de Fatos).
- **Documentação:** Descrições detalhadas de tabelas e colunas (Data Catalog) configuradas nos arquivos `.yml`.

### O Teste de Auditoria do CEO (Carlos Silveira)

Atendendo a um requisito especial de negócios, foi criado um Teste Singular (Singular Test) específico para auditar o faturamento histórico. 
A equipe de contabilidade apontou que as vendas brutas de 2011 deveriam ser exatamente **$ 12.646.112,16**. 
O teste automatizado (`teste_auditoria_vendas_2011.sql`) cruza a `fct_vendas` e valida se o agrupamento financeiro bate milimetricamente com o valor auditado, garantindo a confiança da diretoria nos novos modelos de dados.

## Como executar este projeto

## Como executar o projeto

Para rodar a pipeline de dados e os testes, utilize os seguintes comandos no terminal:

- **Instalar dependências:** `dbt deps`
- **Materializar os modelos:** `dbt run`
- **Executar a suíte de testes:** `dbt test`