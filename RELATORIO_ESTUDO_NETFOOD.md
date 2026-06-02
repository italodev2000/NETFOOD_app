# Relatório de Estudo e Apresentação: MVP NETFOOD

## 1. Visão Geral do Projeto

O **NETFOOD** é um aplicativo móvel desenvolvido em **Flutter** focado na organização e gestão de listas de compras. O objetivo principal do projeto é oferecer uma interface simples e intuitiva para que os usuários possam criar listas, adicionar itens categorizados e acompanhar o progresso de suas compras em tempo real.

O aplicativo foi projetado como um **MVP (Minimum Viable Product)**, o que significa que ele foca nas funcionalidades essenciais para resolver o problema do usuário sem complexidade desnecessária.

---

## 2. Arquitetura e Tecnologias Utilizadas

### 2.1. Tecnologias Principais
*   **Frontend:** Flutter (Dart). Escolhido por permitir o desenvolvimento multiplataforma (Android e iOS) com um único código base, oferecendo alta performance e uma interface fluida.
*   **Backend/Banco de Dados:** Firebase (Cloud Firestore). Utilizado para armazenamento de dados em tempo real. O Firestore é um banco de dados NoSQL orientado a documentos, ideal para sincronização rápida de dados.
*   **Autenticação:** Firebase Auth (preparado na estrutura, embora o fluxo atual permita acesso direto para facilitar testes).

### 2.2. Padrão de Arquitetura
O projeto segue uma estrutura simplificada baseada em **MVC (Model-View-Controller)** adaptada para o ecossistema Flutter:
*   **Model (`lib/model/`):** Contém as classes de dados (`ShoppingList` e `ListItem`). Define a estrutura da informação e como ela é convertida para ser salva no banco de dados.
*   **View (`lib/pages/`):** Contém as interfaces visuais (`HomePage`, `ViewListPage`, `LoginPage`, `GetStartedPage`). Responsável por exibir os dados e capturar as interações do usuário.
*   **Controller/Service (`lib/service/`):** Contém a lógica de comunicação com o banco de dados (`FirestoreService`). Isola as regras de negócio da interface visual.

---

## 3. Estrutura de Dados (Modelagem)

A estrutura de dados foi consolidada para ser eficiente e fácil de manter. O banco de dados salva as informações no formato JSON (Map).

### Classe `ShoppingList` (Lista de Compras)
Representa uma lista completa criada pelo usuário.
*   `id`: Identificador único da lista.
*   `name`: Nome da lista (ex: "Compras do Mês").
*   `emoji`: Ícone visual representativo.
*   `items`: Uma lista (Array) de objetos `ListItem`.
*   `userId`: Identificador do usuário dono da lista.
*   `createdAt`: Data de criação para ordenação.

### Classe `ListItem` (Item da Lista)
Representa um produto individual dentro de uma lista.
*   `id`: Identificador único do item.
*   `name`: Nome do produto (ex: "Maçã").
*   `emoji`: Ícone do produto.
*   `category`: Categoria para futura filtragem (ex: "Frutas").
*   `quantity`: Quantidade desejada.
*   `checked`: Booleano (Verdadeiro/Falso) que indica se o item já foi colocado no carrinho.

---

## 4. Fluxo de Navegação e Telas

O aplicativo possui um fluxo linear e direto:

1.  **GetStartedPage (Tela de Boas-vindas):**
    *   **Objetivo:** Apresentar a proposta de valor do app.
    *   **Destaque Técnico:** Utiliza animações (`AnimationController`, `FadeTransition`, `SlideTransition`) para criar uma entrada visualmente agradável. Foi implementado um `SingleChildScrollView` para garantir que o layout se adapte a telas de diferentes tamanhos sem quebrar (evitando o erro de *overflow*).

2.  **LoginPage (Tela de Acesso):**
    *   **Objetivo:** Simular a entrada do usuário.
    *   **Destaque Técnico:** Atualmente configurada como um "atalho" (bypass) para facilitar testes de usabilidade. O botão "Entrar" navega diretamente para a rota `/home` usando `Navigator.pushReplacementNamed`, o que impede que o usuário volte para a tela de login acidentalmente ao pressionar o botão "Voltar" do Android.

3.  **HomePage (Painel Principal):**
    *   **Objetivo:** Listar todas as listas de compras criadas pelo usuário.
    *   **Destaque Técnico:** Utiliza um `StreamBuilder`. Isso significa que a tela "escuta" o banco de dados em tempo real. Se uma lista for adicionada ou deletada, a interface se atualiza automaticamente sem precisar recarregar a página.

4.  **ViewListPage (Detalhes da Lista):**
    *   **Objetivo:** Visualizar, adicionar e marcar itens de uma lista específica.
    *   **Destaque Técnico:** Possui um `LinearProgressIndicator` que calcula dinamicamente a porcentagem de itens concluídos (`checkedItems / totalItems`). A adição de itens é feita através de um `ModalBottomSheet` (um menu que sobe da parte inferior da tela) exibindo um catálogo pré-definido.

---

## 5. Melhorias Implementadas no Código (Refatoração)

Durante o processo de correção e simplificação, várias melhorias técnicas foram aplicadas:

*   **Consolidação de Modelos:** Arquivos redundantes (`food_iten.dart`, `food.data.dart`) foram removidos. Toda a lógica de dados foi centralizada em `shopping_list.dart`, reduzindo a complexidade e facilitando a manutenção.
*   **Correção de Build Gradle (Android):** O projeto foi atualizado para utilizar a sintaxe moderna do **Kotlin DSL** (`build.gradle.kts`). A versão mínima do SDK (`minSdk`) foi elevada para 21, garantindo compatibilidade total com as bibliotecas modernas do Firebase.
*   **Prevenção de Overflow:** Telas estáticas receberam `SafeArea` e `SingleChildScrollView` para garantir responsividade em dispositivos com telas menores.
*   **Desacoplamento de Serviços:** A comunicação com o Firebase foi isolada na classe `FirestoreService`, seguindo o princípio de responsabilidade única (Single Responsibility Principle).

---

## 6. Pontos de Destaque para a Apresentação

Ao apresentar este projeto, foque nos seguintes argumentos:

1.  **Foco na Experiência do Usuário (UX):** O app foi desenhado para ser rápido. O uso de emojis facilita a identificação visual rápida dos itens.
2.  **Reatividade (Tempo Real):** Graças ao Firebase e ao `StreamBuilder`, o app responde instantaneamente às ações do usuário.
3.  **Código Limpo (Clean Code):** A arquitetura atual é escalável. Se no futuro for necessário adicionar uma funcionalidade de "Compartilhamento de Listas", a estrutura de dados e os serviços já estão preparados para isso.
4.  **Resiliência:** O layout foi testado e ajustado para não quebrar em telas pequenas, demonstrando cuidado com a responsividade.

---
*Relatório gerado para fins de estudo e apresentação acadêmica/profissional.*
