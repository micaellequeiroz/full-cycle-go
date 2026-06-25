# Desafio Go - Full Cycle

Aplicação simples em **Go** empacotada em uma imagem **Docker** otimizada (menos de 2MB),
que imprime no terminal:

```
Full Cycle Rocks!!
```

## 🐳 Imagem no Docker Hub

🔗 https://hub.docker.com/r/micaelleq/full-cycle-go

## ▶️ Como baixar e rodar

```bash
docker run micaelleq/full-cycle-go
```

Saída esperada:

```
Full Cycle Rocks!!
```

## 🛠️ Como a imagem foi construída

O `Dockerfile` usa **multi-stage build** com imagem final `FROM scratch`,
gerando um binário Go estático e enxuto:

- `CGO_ENABLED=0` → binário estático, sem dependência de libc
- `-ldflags "-s -w"` → remove a tabela de símbolos e informações de debug
- `-trimpath` → remove os caminhos de build do binário
- `FROM scratch` → imagem final sem sistema operacional, apenas o binário

Resultado: imagem final com **menos de 2MB**.

## 📦 Build e publicação (referência)

```bash
# Build
docker build -t micaelleq/full-cycle-go .

# Conferir o tamanho da imagem (deve ser < 2MB)
docker images micaelleq/full-cycle-go

# Login e publicação no Docker Hub
docker login
docker push micaelleq/full-cycle-go
```

## 📁 Estrutura do projeto

```
├── Dockerfile   # Configuração da imagem Docker
├── main.go      # Código-fonte da aplicação em Go
├── go.mod       # Definição do módulo Go
└── README.md    # Este arquivo
```
