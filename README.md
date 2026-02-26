E-commerce Analytics Pipeline com dbt & Postgres
Este projeto demonstra a construção de um pipeline de dados moderno utilizando dbt (data build tool) e PostgreSQL. O objetivo é transformar dados brutos de pedidos em tabelas prontas para análise, utilizando boas práticas de engenharia de dados.

🛠️ Tecnologias Utilizadas
Banco de Dados: PostgreSQL

Transformação: dbt (Core)

Linguagens: SQL & Jinja (Macros e Lógica Dinâmica)

🏗️ Arquitetura de Dados
O projeto utiliza uma separação de camadas para garantir a organização:

Camada Raw (Schema public): Onde residem as fontes de dados brutas (raw_orders).

Camada Analytics (Schema analytics): Onde o dbt processa e armazena as transformações finais.

🚀 Funcionalidades Implementadas
Modelagem Incremental: Otimização de performance no modelo orders_enriched para processar apenas novos registros.

Macros e Jinja: Criação de macros personalizadas para conversão de moedas (USD) e lógica de priorização dinâmica.

Qualidade de Dados: Implementação de testes de unique e not_null para garantir a integridade dos IDs.

Governança: Uso de sources e seeds para organizar a linhagem de dados.

📈 Como executar o projeto
Configure o seu arquivo profiles.yml para conectar ao seu banco Postgres local.

Carregue os dados de referência: dbt seed

Execute as transformações: dbt run

Verifique a qualidade dos dados: dbt test

Gere a documentação e o gráfico de linhagem: dbt docs generate seguido de dbt docs serve