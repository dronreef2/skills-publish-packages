# Docker Package Boilerplate - Template para GitHub Packages

Este é um template completo para criar projetos que publicam imagens Docker no GitHub Packages usando GitHub Actions.

## 📁 Estrutura do Projeto

```
meu-projeto/
├── .github/
│   └── workflows/
│       └── publish.yml
├── Dockerfile
├── docker-compose.yml
├── nginx.conf
├── entrypoint.sh
├── .dockerignore
├── index.html
└── README.md
```

## 🐳 Dockerfile

```dockerfile
# Use a imagem base leve do Nginx
FROM nginx:alpine

# Instale ferramentas básicas para manutenção (opcional, mas útil)
RUN apk add --no-cache curl

# Copie a configuração customizada do Nginx
COPY nginx.conf /etc/nginx/nginx.conf

# Copie os arquivos do projeto para o diretório padrão do Nginx
COPY . /usr/share/nginx/html

# Copie o script de entrada
COPY entrypoint.sh /entrypoint.sh

# Ajuste permissões
RUN chmod +x /entrypoint.sh

# Exponha a porta 80
EXPOSE 80

# Use o script de entrada
CMD ["/entrypoint.sh"]
```

## ⚙️ GitHub Actions Workflow (.github/workflows/publish.yml)

```yaml
name: Publish to Docker
on:
  push:
    branches:
      - main
permissions:
  packages: write
  contents: read
jobs:
  publish:
    runs-on: ubuntu-latest
    steps:
      - name: Checkout
        uses: actions/checkout@v4

      # Adicione seus testes aqui se necessário...

      - name: Docker meta
        id: meta
        uses: docker/metadata-action@v5
        with:
          images: ghcr.io/YOUR_USERNAME/YOUR_REPO/YOUR_IMAGE_NAME
          tags: type=sha

      - name: Login to GHCR
        uses: docker/login-action@v3
        with:
          registry: ghcr.io
          username: ${{ github.repository_owner }}
          password: ${{ secrets.GITHUB_TOKEN }}

      - name: Build container
        uses: docker/build-push-action@v5
        with:
          context: .
          push: true
          tags: ${{ steps.meta.outputs.tags }}
```

## 🌐 Configuração Nginx (nginx.conf)

```nginx
events {
    worker_connections 1024;
}

http {
    include       /etc/nginx/mime.types;
    default_type  application/octet-stream;

    # Logs
    access_log /var/log/nginx/access.log;
    error_log /var/log/nginx/error.log;

    # Compressão Gzip
    gzip on;
    gzip_vary on;
    gzip_min_length 1024;
    gzip_types text/plain text/css application/json application/javascript text/xml application/xml application/xml+rss text/javascript;

    # Cache
    open_file_cache max=1000 inactive=20s;
    open_file_cache_valid 30s;
    open_file_cache_min_uses 2;
    open_file_cache_errors on;

    server {
        listen 80;
        server_name localhost;

        # Segurança básica
        add_header X-Frame-Options DENY;
        add_header X-Content-Type-Options nosniff;
        add_header X-XSS-Protection "1; mode=block";

        # Diretório raiz
        root /usr/share/nginx/html;
        index index.html;

        # Cache para arquivos estáticos
        location ~* \.(js|css|png|jpg|jpeg|gif|ico|svg)$ {
            expires 1y;
            add_header Cache-Control "public, immutable";
        }

        # Página principal
        location / {
            try_files $uri $uri/ =404;
        }

        # Health check
        location /health {
            access_log off;
            return 200 "OK\n";
            add_header Content-Type text/plain;
        }
    }
}
```

## 🚀 Script de Entrada (entrypoint.sh)

```bash
#!/bin/sh

# Ajustar permissões em runtime (apenas se necessário)
if [ ! -d /run/nginx ]; then
    mkdir -p /run/nginx
fi

# Iniciar Nginx
exec nginx -g "daemon off;"
```

## 🐙 Docker Compose (docker-compose.yml)

```yaml
version: '3.8'

services:
  minha-app:
    build: .
    ports:
      - "8080:80"
    environment:
      - NGINX_PORT=80
    restart: unless-stopped
    healthcheck:
      test: ["CMD", "curl", "-f", "http://localhost/health"]
      interval: 30s
      timeout: 10s
      retries: 3
```

## 🚫 Docker Ignore (.dockerignore)

```dockerignore
# Arquivos Git
.git
.gitignore

# Documentação
README.md
LICENSE

# Configurações GitHub
.github

# Arquivos temporários
*.tmp
*.log

# Node modules (se houver no futuro)
node_modules

# Docker (exceto arquivos necessários)
Dockerfile
.dockerignore
# nginx.conf é necessário para o build, então não ignorar
```

## 🌟 Exemplo de Aplicação Web (index.html)

```html
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Minha App Docker</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 800px;
            margin: 0 auto;
            padding: 20px;
            background-color: #f5f5f5;
        }
        .container {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        h1 {
            color: #333;
            text-align: center;
        }
        .status {
            text-align: center;
            margin: 20px 0;
            padding: 10px;
            background: #e8f5e8;
            border: 1px solid #4caf50;
            border-radius: 5px;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>🚀 Minha Aplicação Docker</h1>
        <div class="status">
            ✅ Aplicação rodando com sucesso no Docker!<br>
            🐳 Containerizado e pronto para deploy
        </div>
        <p>Esta é uma aplicação de exemplo que demonstra como usar Docker com GitHub Packages.</p>
    </div>

    <script>
        // Exemplo simples de JavaScript
        console.log('🚀 Aplicação Docker carregada com sucesso!');
    </script>
</body>
</html>
```

## 📝 README.md Template

```markdown
# Meu Projeto Docker

Uma aplicação containerizada pronta para publicação no GitHub Packages.

## 🚀 Como Usar

### Desenvolvimento Local

1. Clone o repositório:
```bash
git clone https://github.com/YOUR_USERNAME/YOUR_REPO.git
cd YOUR_REPO
```

2. Execute com Docker Compose:
```bash
docker-compose up --build
```

3. Acesse: http://localhost:8080

### Publicação no GitHub Packages

1. Configure as permissões do repositório:
   - Vá em Settings > Actions > General
   - Em "Workflow permissions", selecione "Read and write permissions"

2. Atualize o workflow `.github/workflows/publish.yml`:
   - Substitua `YOUR_USERNAME` pelo seu nome de usuário
   - Substitua `YOUR_REPO` pelo nome do repositório
   - Substitua `YOUR_IMAGE_NAME` por um nome para sua imagem

3. Faça push para a branch main:
```bash
git add .
git commit -m "Initial commit"
git push origin main
```

4. A imagem será automaticamente publicada no GitHub Container Registry (GHCR)

## 🏗️ Arquitetura

- **Nginx Alpine**: Servidor web leve e otimizado
- **Docker**: Containerização completa
- **GitHub Actions**: CI/CD automatizado
- **GitHub Packages**: Registro de containers

## 📊 Health Check

A aplicação inclui um endpoint de health check em `/health` para monitoramento.

## 🔒 Segurança

- Headers de segurança configurados
- Nginx otimizado para produção
- Imagem base Alpine (mínima)

## 📦 Dependências

- Docker
- Docker Compose (opcional, para desenvolvimento)

---

Feito com ❤️ usando Docker e GitHub Actions
```

## 🛠️ Como Usar Este Boilerplate

1. **Clone ou copie** os arquivos para seu novo projeto
2. **Personalize** os nomes nos arquivos:
   - `YOUR_USERNAME` → seu nome de usuário do GitHub
   - `YOUR_REPO` → nome do seu repositório
   - `YOUR_IMAGE_NAME` → nome da sua imagem Docker
3. **Adapte** o conteúdo da aplicação (index.html) conforme necessário
4. **Configure** as permissões do repositório no GitHub
5. **Faça push** e veja sua imagem sendo publicada automaticamente!

## 🎯 Benefícios Desta Configuração

- ✅ **Automação Completa**: Build e publicação automática
- ✅ **Otimização**: Nginx configurado para produção
- ✅ **Segurança**: Headers e configurações de segurança
- ✅ **Performance**: Compressão Gzip e cache otimizado
- ✅ **Monitoramento**: Health check integrado
- ✅ **Leve**: Baseado em Alpine Linux

Este boilerplate é perfeito para aplicações web estáticas, SPAs, ou qualquer projeto que precise ser containerizado e publicado no GitHub Packages!</content>
<filePath">/workspaces/skills-publish-packages/docker-package-boilerplate.md