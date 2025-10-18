# Projeto Agenda em Ruby on Rails

Este é um projeto de uma agenda de tarefas (To-Do list) desenvolvido como parte de um estudo prático sobre o framework Ruby on Rails.

## Objetivo

O principal objetivo deste projeto é aplicar e aprofundar os conhecimentos em Ruby on Rails. Ele foi criado com a intenção de ser um exercício prático, explorando conceitos fundamentais do framework, como:

**Arquitetura MVC (Model-View-Controller)**

**Active Record** para manipulação do banco de dados e validações de modelo.

**Roteamento** (Routes) para definir as URLs da aplicação.

**Views** com `html.erb` para a renderização de páginas.

**Scaffolding** e operações **CRUD** (Create, Read, Update, Delete).

## Funcionalidades

A aplicação funciona como um sistema de gerenciamento de tarefas, onde o usuário pode:

- **Criar** novas tarefas com título, descrição, data de início e data de término.
- **Listar** todas as tarefas cadastradas.
- **Visualizar** os detalhes de uma tarefa específica.
- **Editar** as informações de uma tarefa existente.
- **Excluir** tarefas.

O modelo de `Tarefa` possui validações para garantir a integridade dos dados, como a obrigatoriedade de preenchimento dos campos e regras para que a data de início não seja no passado e a data de término seja posterior à de início.

## Como Executar o Projeto

Para rodar este projeto localmente, siga os passos abaixo:

1. **Clone o repositório**

   ```bash
   git clone <URL_DO_SEU_REPOSITORIO>
   cd Agenda
   ```
2. **Instale as dependências (gems)**

   ```bash
   bundle install
   ```
3. **Crie e configure o banco de dados**

   ```bash
   rails db:create
   rails db:migrate
   ```
4. **Inicie o servidor Rails**

   ```bash
   rails server
   ```
5. Abra seu navegador e acesse `http://localhost:3000/tarefas` para ver a aplicação funcionando.
