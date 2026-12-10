# Arquitetura e Estrutura do Projeto

**Projeto:** Currículo Interativo
**Versão:** 0.1 — Definição inicial
**Status:** Em elaboração
**Responsável:** Jéssica Oliveira

## 1. Objetivo

Definir a arquitetura da aplicação Currículo Interativo, estabelecendo a organização dos componentes, as responsabilidades de cada camada, a comunicação entre elas e a estrutura de diretórios do projeto.

## 2. Arquitetura da aplicação

A aplicação será organizada em três camadas principais:

- **Frontend:** responsável pela interface e interação com o recrutador.
- **Backend:** responsável pela lógica da aplicação, processamento das solicitações e comunicação com o banco de dados.
- **Banco de dados:** responsável pelo armazenamento dos dados estruturados da aplicação.

O repositório de evidências será mantido em arquivos do próprio projeto, com referências organizadas em JSON.

## 3. Tecnologias previstas

| Componente          | Tecnologia                 |
| ------------------- | -------------------------- |
| Frontend            | HTML, CSS e JavaScript     |
| Backend             | Python                     |
| Comunicação         | API REST                   |
| Banco de dados      | PostgreSQL                 |
| Evidências          | Arquivos do projeto e JSON |
| Versionamento       | Git e GitHub               |
| Testes de interface | Cypress                    |
| Testes unitários    | Jest                       |

**Observação:** o framework Python para construção da API ainda será definido.

## 4. Comunicação entre os componentes

O frontend realizará requisições à API REST. O backend receberá essas solicitações, executará as operações necessárias e consultará o banco de dados quando necessário.

O backend retornará as informações ao frontend, que será responsável por apresentá-las ao recrutador.

O frontend não realizará conexão direta com o banco de dados.

As evidências serão referenciadas por um arquivo JSON, que permitirá localizar os documentos e demais arquivos armazenados no repositório do projeto.

## 5. Responsabilidades dos componentes

### 5.1 Frontend

- Apresentar as informações profissionais.
- Exibir categorias e habilidades.
- Permitir a seleção de uma ou mais habilidades.
- Atualizar a visualização conforme os filtros selecionados.
- Apresentar formações relacionadas às habilidades.
- Exibir evidências e links para os arquivos correspondentes.
- Disponibilizar os canais de contato.

### 5.2 Backend

- Disponibilizar os endpoints da API.
- Receber e processar as requisições do frontend.
- Aplicar as regras de negócio necessárias.
- Consultar e retornar dados do banco de dados.
- Organizar o acesso aos arquivos de evidências, quando necessário.

### 5.3 Banco de dados

Armazenar os dados estruturados referentes a:

- Categorias.
- Habilidades.
- Formações.
- Instituições.
- Relacionamentos entre habilidades e formações.

### 5.4 Repositório de evidências

A pasta `evidencias/` conterá o arquivo `evidencias.json`, responsável por:

- Armazenar os metadados das evidências.
- Manter os trechos de pré-visualização que serão apresentados nos disclosures.
- Registrar os caminhos dos arquivos originais dentro do projeto.
- Relacionar as evidências às habilidades correspondentes.

Os arquivos originais permanecerão em seus respectivos diretórios no projeto, sem necessidade de duplicação na pasta `evidencias/`.

## 6. Estrutura de diretórios

```text
curriculo-interativo/
│
├── docs/
│   ├── 01-analise-de-requisitos.md
│   ├── 02-registro-de-decisoes.md
│   ├── 03-modelagem-do-sistema/
│   ├── 04-modelagem-banco-de-dados/
│   └── 05-arquitetura-e-estrutura-do-projeto.md
│
├── frontend/
│   ├── index.html
│   ├── css/
│   │   └── style.css
│   ├── js/
│   │   └── script.js
│   └── assets/
│       ├── img/
│       └── icons/
│
├── backend/
│   ├── app/
│   │   ├── main.py
│   │   ├── routes/
│   │   ├── models/
│   │   ├── schemas/
│   │   ├── services/
│   │   └── database/
│   ├── tests/
│   └── requirements.txt
│
├── database/
│   └── sql/
│       ├── 01-create-tables.sql
│       ├── 02-constraints.sql
│       └── 03-insert-data.sql
│
├── evidencias/
│   └── evidencias.json
│
├── tests/
│   ├── unit/
│   └── e2e/
│       └── cypress/
│
├── .gitignore
├── .gitattributes
└── README.md
```

## 7. Organização das pastas

| Diretório               | Responsabilidade                                        |
| ----------------------- | ------------------------------------------------------- |
| `docs/`                 | Documentação, requisitos, decisões e diagramas.         |
| `frontend/`             | Arquivos da interface da aplicação.                     |
| `backend/`              | Código Python e componentes da API.                     |
| `backend/app/routes/`   | Rotas e endpoints da API.                               |
| `backend/app/models/`   | Representações dos dados utilizados pelo backend.       |
| `backend/app/schemas/`  | Estruturas e validações dos dados de entrada e saída.   |
| `backend/app/services/` | Operações e regras da aplicação.                        |
| `backend/app/database/` | Configuração e acesso ao banco de dados.                |
| `database/sql/`         | Scripts SQL de criação, restrições e inserção de dados. |
| `evidencias/`           | Arquivos e referências das evidências do projeto.       |
| `tests/`                | Organização dos testes automatizados.                   |

## 8. Decisões pendentes

- Definição do framework Python para a API.
- Definição da estratégia de conexão e acesso ao PostgreSQL.
- Detalhamento dos endpoints da API.
- Definição da configuração dos ambientes de desenvolvimento e testes.

Essas definições serão detalhadas durante as próximas etapas de implementação.

## 9. Considerações

A estrutura proposta poderá receber ajustes conforme o desenvolvimento da aplicação avançar. A organização inicial busca manter a separação de responsabilidades, facilitar a manutenção e permitir a evolução do projeto.
