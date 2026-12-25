# MovieFlix

Aplicação REST para gerenciamento de filmes, usuários e resenhas, desenvolvida com Spring Boot e PostgreSQL, utilizando Docker para conteinerização, Nginx como reverse proxy e GitHub Actions para automação do pipeline CI/CD.

## Arquitetura da aplicação

O projeto utiliza uma arquitetura baseada em múltiplos containers Docker, separando a aplicação, o banco de dados e o servidor proxy em serviços independentes.

### Visão geral

```mermaid
flowchart TB
    U[Cliente HTTP / Navegador]
    N[Nginx - Reverse Proxy]
    A[Spring Boot - API REST]
    D[(PostgreSQL)]

    U -->|HTTP :8080| N
    N -->|Proxy :8080| A
    A -->|JDBC| D

    subgraph Docker Compose
        N
        A
        D
    end
```

### Serviços Docker

| Serviço | Tecnologia | Responsabilidade |
|---|---|---|
| `proxy` | Nginx 1.27 | Recebe requisições externas e encaminha para a aplicação. |
| `app` | Spring Boot / Java 21 | Executa a API REST e as regras da aplicação. |
| `db` | PostgreSQL 16 | Armazena filmes, usuários e resenhas. |

Os serviços são definidos no `compose.yaml` e executados em uma rede interna criada pelo Docker Compose.

**Comunicação entre containers:**

- O Nginx acessa a aplicação pelo nome do serviço: `app:8080`.
- A aplicação acessa o banco pelo nome do serviço: `db:5432`.
- O banco não precisa expor sua porta diretamente ao host.
- O acesso externo à aplicação ocorre pela porta `8080` do Nginx.

### Persistência de dados

O PostgreSQL utiliza um volume Docker nomeado (`pgdata`), permitindo preservar os dados mesmo após a recriação dos containers.

Isso separa o ciclo de vida do container do ciclo de vida dos dados persistidos.

## Nginx — Reverse Proxy

O Nginx atua como ponto de entrada da aplicação, recebendo as requisições HTTP e encaminhando-as para o serviço Spring Boot.

Fluxo de uma requisição:

1. O cliente acessa `http://localhost:8080`.
2. O Nginx recebe a requisição na porta 80 do container.
3. O proxy encaminha a requisição para `http://app:8080`.
4. A aplicação processa a requisição e consulta o PostgreSQL quando necessário.
5. A resposta retorna ao cliente através do Nginx.

Essa configuração desacopla o acesso externo da aplicação e permite adicionar configurações de proxy, roteamento e HTTPS sem modificar os controllers.

## CI/CD — GitHub Actions

O projeto utiliza GitHub Actions para automatizar a integração contínua e a entrega da aplicação.

O workflow é executado em eventos de `push` na branch `main` e em `pull requests`.

### Pipeline de automação

```mermaid
flowchart TD
    A[Push / Pull Request] --> B[Checkout do repositório]
    B --> C[Configuração Java 21]
    C --> D[Inicialização do PostgreSQL]
    D --> E[Testes Maven - mvn verify]
    E --> F[Build da imagem Docker]
    F --> G[Smoke Test]
    G --> H{Push na main?}
    H -->|Sim| I[Login no Docker Hub]
    I --> J[Publicação das imagens]
    H -->|Não| K[Fim do workflow]
    J --> K
```

### Etapas do pipeline

| Etapa | Descrição |
|---|---|
| Checkout | Obtém o código-fonte do repositório. |
| Setup Java | Configura o ambiente Java 21 e cache do Maven. |
| PostgreSQL | Inicializa um banco PostgreSQL para execução dos testes. |
| Testes | Executa `mvn -B verify`. |
| Docker Build | Constrói a imagem da aplicação. |
| Smoke Test | Executa a imagem em um container conectado a um PostgreSQL e verifica `/actuator/health`. |
| Docker Login | Autentica no Docker Hub quando o evento é um push na branch principal. |
| Docker Push | Publica as tags `latest` e a identificação do commit (`github.sha`). |

### Estratégia de publicação

A imagem Docker é identificada por duas tags:

- `latest`: versão mais recente publicada.
- `github.sha`: identificação única do commit que originou a imagem.

A publicação no Docker Hub ocorre somente em pushes na branch `main`. Pull requests executam as etapas de validação, sem publicar imagens.

As credenciais do Docker Hub são armazenadas nos GitHub Actions Secrets:

- `DOCKERHUB_USER`
- `DOCKERHUB_TOKEN`

## Tecnologias utilizadas

| Tecnologia | Utilização |
|---|---|
| Java 21 | Linguagem e ambiente de execução. |
| Spring Boot | Desenvolvimento da API REST. |
| Spring Data JPA / Hibernate | Persistência e mapeamento objeto-relacional. |
| PostgreSQL 16 | Banco de dados relacional. |
| Docker | Conteinerização da aplicação e infraestrutura. |
| Docker Compose | Orquestração dos serviços locais. |
| Nginx | Reverse proxy HTTP. |
| GitHub Actions | Automação CI/CD. |
| Docker Hub | Armazenamento e distribuição das imagens. |
| Maven | Build e gerenciamento de dependências. |
| Postman | Testes e validação dos endpoints REST. |

## Funcionalidades da API

| Método | Endpoint | Funcionalidade |
|---|---|---|
| GET | `/filmes` | Listagem de filmes. |
| POST | `/filmes` | Cadastro de filmes. |
| POST | `/usuarios` | Cadastro de usuários. |
| POST | `/usuarios/login` | Login provisório. |
| GET | `/resenhas/{filmeId}` | Consulta de resenhas por filme. |
| POST | `/resenhas` | Cadastro de resenhas. |

## Organização do projeto

```text
movieflix/
├── .github/
│   └── workflows/
│       └── ci-cd.yml
│
├── src/
│   └── main/
│       └── java/
│           └── com/ada/movieflix/
│               ├── entity/
│               ├── repository/
│               └── web/
│                   ├── controller/
│                   └── dto/
│
├── database/
│   └── init.sql
│
├── scripts/
│   ├── seed.ps1
│   └── seed.sh
│
├── Dockerfile
├── compose.yaml
├── nginx.conf
├── pom.xml
├── MovieFlix.postman_collection.json
└── README.md
```

## Configuração e execução do projeto

### Pré-requisitos

- Git
- Docker Desktop (Windows) ou Docker Engine + Docker Compose (Linux)
- PowerShell (Windows) ou Bash (Linux/macOS)
- Postman (opcional, para testar os endpoints)

### 1. Clonar o repositório

```bash
git clone <URL_DO_REPOSITORIO>
cd movieflix
```

### 2. Construir e iniciar os containers

Na raiz do projeto, execute:

```bash
docker compose up --build -d
```

O comando constrói a imagem da aplicação e inicia os três serviços:

- PostgreSQL;
- Spring Boot;
- Nginx.

Verifique se os containers estão em execução:

```bash
docker compose ps
```

### 3. Popular o banco de dados

Após iniciar os containers, é necessário executar o script de seed para inserir os dados iniciais.

Essa etapa deve acontecer depois que a aplicação Spring Boot estiver inicializada, pois é ela que cria as tabelas do banco por meio do Hibernate.

Na pasta `scripts`, existem versões do script para diferentes ambientes.

**Windows (PowerShell):**

Na raiz do projeto:

```powershell
powershell -ExecutionPolicy Bypass -File ".\scripts\seed.ps1"
```

Ou, diretamente no PowerShell:

```powershell
.\scripts\seed.ps1
```

**Linux/macOS (Bash):**

Na raiz do projeto:

```bash
chmod +x ./scripts/seed.sh
./scripts/seed.sh
```

Os scripts aguardam a disponibilidade dos serviços e executam o arquivo `database/init.sql` no PostgreSQL, inserindo os dados iniciais de usuários, filmes e resenhas.

> **Importante:** o seed é uma etapa de inicialização dos dados de demonstração. Se o volume `pgdata` já contiver registros com os mesmos IDs, a execução poderá gerar conflitos de chave primária.

### 4. Acessar a aplicação

Com os containers em execução, a aplicação fica disponível através do Nginx:

```text
http://localhost:8080
```

Endpoint de verificação de saúde:

```text
http://localhost:8080/actuator/health
```

### 5. Testar os endpoints com Postman

Na raiz do projeto existe uma collection do Postman:

```text
MovieFlix.postman_collection.json
```

Para utilizá-la:

1. Abra o Postman.
2. Clique em **Import**.
3. Selecione o arquivo `MovieFlix.postman_collection.json` localizado na raiz do projeto.
4. Aguarde a importação das requisições.
5. Execute os endpoints para testar as funcionalidades da API.

A URL base utilizada nas requisições locais é:

```text
http://localhost:8080
```

A collection permite testar as operações de cadastro e consulta de filmes, cadastro de usuários, login e gerenciamento de resenhas.

### 6. Consultar logs

Para acompanhar os logs da aplicação:

```bash
docker compose logs -f app
```

Para consultar os logs de todos os serviços:

```bash
docker compose logs -f
```

### 7. Encerrar os serviços

```bash
docker compose down
```

Para remover também o volume persistente do PostgreSQL:

```bash
docker compose down -v
```

> **Atenção:** `down -v` remove os dados persistidos do banco.

## Objetivo do projeto

Demonstrar a construção e implantação de uma aplicação distribuída em containers, explorando conceitos de:

- Conteinerização e isolamento de serviços.
- Orquestração de containers com Docker Compose.
- Comunicação entre serviços em redes Docker.
- Reverse proxy com Nginx.
- Persistência de dados com volumes.
- Integração contínua e testes automatizados.
- Construção, versionamento e publicação de imagens Docker.
- Automação de entrega utilizando GitHub Actions.
- Testes de APIs REST com Postman.