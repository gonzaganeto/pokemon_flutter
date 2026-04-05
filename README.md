# 📱 Pokemon App (Flutter + Riverpod + Clean Architecture)

Aplicação Flutter simples construída com foco em **gerenciamento de estado utilizando Riverpod** e organização em **Clean Architecture**.

O objetivo principal deste projeto não é apenas exibir dados, mas demonstrar uma **estrutura escalável, desacoplada e previsível**, mesmo em um cenário pequeno.

---

## 🚀 Funcionalidades

* Listagem de Pokémons consumindo a API pública
* Navegação para tela de detalhe
* Exibição de nome e imagem do Pokémon
* Tratamento de estados assíncronos (loading, erro, sucesso)

---

## 🧠 Arquitetura

O projeto foi estruturado seguindo princípios de **Clean Architecture**, com separação clara de responsabilidades:

* **Presentation**

  * UI (pages/widgets)
  * Providers (Riverpod)

* **Domain**

  * Entities
  * Repositories (contratos)
  * Usecases

* **Data**

  * Models (representação da API)
  * Datasources (acesso externo)
  * Repository implementations

* **Core**

  * Configuração de rede (Dio)
  * Utilitários e erros

Essa abordagem garante:

* Baixo acoplamento
* Facilidade de manutenção
* Possibilidade de substituição de implementações (ex: API → mock)

---

## 🔁 Gerenciamento de Estado

Utilizamos Riverpod para:

* Injeção de dependências
* Controle de estado reativo
* Separação entre lógica e UI

Exemplo de fluxo:

UI → Provider → Usecase → Repository → DataSource → API

---

## 🌐 API

Os dados são consumidos da PokeAPI:

* Endpoint: `https://pokeapi.co/api/v2/pokemon`
* Detalhes via URL individual retornada na listagem

---

## 🛠️ Tecnologias

* Flutter
* Dart
* Riverpod
* Dio

---

## 📦 Estrutura de Pastas

```
lib/
 ├── core/
 ├── features/
 │    └── pokemon/
 │         ├── data/
 │         ├── domain/
 │         └── presentation/
```

---

## ▶️ Como rodar o projeto

```bash
flutter pub get
flutter run
```

---

## 🎯 Objetivo do Projeto

Este projeto foi desenvolvido com foco em:

* Aprender e aplicar Riverpod de forma estruturada
* Entender na prática o fluxo de dados em uma arquitetura limpa
* Evitar acoplamento entre UI e camada de dados

---

## ⚠️ Observações

* Algumas decisões foram mantidas simples intencionalmente (ex: ausência de cache e paginação)
* A arquitetura pode parecer mais verbosa para um app pequeno, mas foi adotada para fins de aprendizado e escalabilidade

---

## 📌 Próximos passos (possíveis melhorias)

* Paginação da lista
* Cache local
* Tratamento de erros estruturado
* Modelagem completa do detalhe do Pokémon
* Testes unitários

---

## 👨‍💻 Autor

Desenvolvido como estudo de arquitetura e gerenciamento de estado em Flutter.
