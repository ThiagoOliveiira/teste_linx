
# Cadastro de Clientes e Consulta de CEP

Este é um projeto em Flutter para cadastro de clientes com preenchimento automático de endereço em tempo real através da API do ViaCEP. O aplicativo foi desenvolvido seguindo os princípios de **Clean Architecture** e gerenciamento de estado com **Cubit/BLoc**.

---

## 🛠️ Tecnologias e Bibliotecas Utilizadas

* **Flutter 3.44.1** (Gerenciado via **FVM**)
* **Flutter BLoc / Cubit** — Gerenciamento de estado previsível e reativo.
* **GoRouter** — Navegação declarativa estruturada por escopos de rotas.
* **GetIt** — Inversão e injeção de dependências (Service Locator).
* **Equatable** — Comparação de objetos por valor (otimização de rebuilds).
* **Mocktail & Bloc Test** — Ferramentas para a suíte de testes unitários.

---

## 🚀 Como Executar o Projeto

Como o projeto utiliza o **FVM (Flutter Version Management)** para garantir a consistência da versão do SDK, utilize o prefixo `fvm` antes dos comandos tradicionais do Flutter.


### 2. Configurar a Versão do Flutter (FVM)

Certifique-se de ter o FVM instalado globalmente. Caso não tenha, instale com `dart pub global activate fvm`. Em seguida, execute na raiz do projeto:

```bash
fvm use 3.44.1

```

### 3. Instalar as Dependências

```bash
fvm flutter pub get

```

### 4. Rodar a Suíte de Testes Unitários

Antes de subir o app, você pode validar as regras de negócio rodando os testes automatizados:

```bash
fvm flutter test

```

### 5. Executar o Aplicativo

Escolha o dispositivo (emulador ou dispositivo físico) e execute:

```bash
fvm flutter run

```