# Levantamento de Dados

**Projeto:** Currículo Interativo  
**Etapa:** Levantamento e organização dos dados para modelagem UML

## 1. Objetivo

Identificar e organizar os dados necessários para compor o Currículo Interativo, considerando as informações profissionais, acadêmicas e as competências que serão apresentadas aos recrutadores.

O levantamento serve como base para a definição das classes, atributos e relacionamentos representados no Diagrama UML de Classes.

## 2. Grupos de informações e atributos identificados

### 2.1. Perfil

Informações de identificação e apresentação profissional.

- Nome
- Título profissional
- Subtítulo
- Descrição
- Objetivo profissional
- Sobre mim
- Localização

### 2.2. Contato

Informações e links que permitem ao recrutador entrar em contato ou acessar os perfis profissionais.

- Telefone
- E-mail
- LinkedIn
- GitHub

### 2.3. Experiência profissional

Informações sobre experiências profissionais anteriores.

- Cargo
- Empresa
- Local
- Data de início
- Data de término
- Descrição das atividades e responsabilidades

### 2.4. Formação

Informações sobre cursos e instituições de ensino.

- Instituição
- Nível ou tipo de formação
- Nome do curso
- Data de início
- Data de término ou previsão de conclusão
- Status (cursando, concluído ou pausado)

### 2.5. Categoria

Agrupamento utilizado para organizar as habilidades por áreas de conhecimento.

- Identificador
- Nome da categoria

Exemplos: Análise e Modelagem de Sistemas, Testes de Software, Ferramentas, Programação e Desenvolvimento Web, Banco de Dados, Metodologias e Competências Comportamentais.

### 2.6. Habilidade

Competências técnicas e comportamentais apresentadas no currículo.

- Identificador
- Nome da habilidade
- Categoria à qual pertence

### 2.7. Evidência

Referências aos documentos e materiais do próprio projeto que demonstram a aplicação prática das habilidades.

- Identificador
- Caminho do arquivo no repositório

As evidências podem incluir documentos de análise, diagramas, códigos e outros materiais produzidos durante o desenvolvimento do projeto.

## 3. Origem e finalidade dos dados

O levantamento foi realizado a partir das seguintes fontes:

- **Currículo profissional existente:** utilizado como referência para identificar informações pessoais, contatos, experiências profissionais e formações.
- **Informações acadêmicas e cursos realizados:** utilizadas para identificar as formações, instituições, períodos e respectivos status.
- **Inventário de habilidades:** elaborado a partir dos conhecimentos, ferramentas, competências e conteúdos estudados ou praticados.
- **Definição dos requisitos do projeto:** utilizada para identificar os dados necessários à organização das habilidades, categorias, formações e evidências.

A finalidade é estruturar as informações para que o sistema consiga apresentá-las de maneira organizada e permitir que o recrutador filtre habilidades e consulte suas respectivas formações e evidências.

## 4. Relação com a modelagem UML

A partir do levantamento, foram identificadas as classes e os relacionamentos necessários para representar os dados do sistema.

O Diagrama UML de Classes contempla as seguintes classes:

- Categoria
- Habilidade
- Formação
- Instituição
- Evidência

As informações de perfil, contato e experiência profissional serão apresentadas diretamente na estrutura HTML da aplicação, não sendo necessário representá-las como classes no modelo atual.

**Artefato relacionado:** `UML – Diagrama de Classes.drawio`

O diagrama representa os atributos e as associações entre as classes, servindo como base para a próxima etapa de modelagem do banco de dados.