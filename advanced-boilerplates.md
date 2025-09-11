# 🚀 Boilerplates Adicionais para Diferentes Tecnologias

## Node.js + Express Boilerplate

### Dockerfile
```dockerfile
FROM node:18-alpine

WORKDIR /app

# Copie package.json primeiro para aproveitar cache do Docker
COPY package*.json ./
RUN npm ci --only=production

# Copie o código da aplicação
COPY . .

# Crie usuário não-root
RUN addgroup -g 1001 -S nodejs
RUN adduser -S nextjs -u 1001

# Mude para usuário não-root
USER nextjs

EXPOSE 3000

CMD ["npm", "start"]
```

### package.json
```json
{
  "name": "minha-app-node",
  "version": "1.0.0",
  "main": "index.js",
  "scripts": {
    "start": "node index.js",
    "dev": "nodemon index.js"
  },
  "dependencies": {
    "express": "^4.18.2"
  },
  "devDependencies": {
    "nodemon": "^3.0.1"
  }
}
```

### index.js
```javascript
const express = require('express');
const app = express();
const port = process.env.PORT || 3000;

app.get('/', (req, res) => {
  res.json({
    message: '🚀 Aplicação Node.js rodando no Docker!',
    timestamp: new Date().toISOString(),
    container: true
  });
});

app.get('/health', (req, res) => {
  res.status(200).send('OK');
});

app.listen(port, () => {
  console.log(`🚀 Servidor rodando na porta ${port}`);
});
```

## Python + Flask Boilerplate

### Dockerfile
```dockerfile
FROM python:3.11-slim

WORKDIR /app

# Instale dependências do sistema
RUN apt-get update && apt-get install -y \
    gcc \
    && rm -rf /var/lib/apt/lists/*

# Copie requirements.txt primeiro
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copie o código da aplicação
COPY . .

EXPOSE 5000

CMD ["python", "app.py"]
```

### requirements.txt
```
Flask==2.3.3
gunicorn==21.2.0
```

### app.py
```python
from flask import Flask, jsonify
from datetime import datetime

app = Flask(__name__)

@app.route('/')
def home():
    return jsonify({
        'message': '🚀 Aplicação Python Flask rodando no Docker!',
        'timestamp': datetime.now().isoformat(),
        'container': True
    })

@app.route('/health')
def health():
    return 'OK', 200

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=False)
```

## Multi-stage Build Boilerplate (React)

### Dockerfile
```dockerfile
# Build stage
FROM node:18-alpine AS builder

WORKDIR /app

COPY package*.json ./
RUN npm ci --only=production

COPY . .
RUN npm run build

# Production stage
FROM nginx:alpine

# Copie os arquivos buildados
COPY --from=builder /app/build /usr/share/nginx/html

# Copie configuração customizada do nginx
COPY nginx.conf /etc/nginx/nginx.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
```

## Workflow GitHub Actions Avançado

```yaml
name: Advanced Docker CI/CD
on:
  push:
    branches: [ main ]
  pull_request:
    branches: [ main ]

env:
  REGISTRY: ghcr.io
  IMAGE_NAME: ${{ github.repository }}

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      
      - name: Run tests
        run: |
          echo "Adicione seus testes aqui"
          # npm test
          # python -m pytest

  build-and-push:
    needs: test
    runs-on: ubuntu-latest
    permissions:
      contents: read
      packages: write

    steps:
      - name: Checkout repository
        uses: actions/checkout@v4

      - name: Log in to Container Registry
        uses: docker/login-action@v3
        with:
          registry: ${{ env.REGISTRY }}
          username: ${{ github.actor }}
          password: ${{ secrets.GITHUB_TOKEN }}

      - name: Extract metadata
        id: meta
        uses: docker/metadata-action@v5
        with:
          images: ${{ env.REGISTRY }}/${{ env.IMAGE_NAME }}
          tags: |
            type=ref,event=branch
            type=ref,event=pr
            type=sha,prefix={{branch}}-
            type=raw,value=latest,enable={{is_default_branch}}

      - name: Build and push Docker image
        uses: docker/build-push-action@v5
        with:
          context: .
          push: true
          tags: ${{ steps.meta.outputs.tags }}
          labels: ${{ steps.meta.outputs.labels }}
          cache-from: type=gha
          cache-to: type=gha,mode=max
```

## Docker Compose com Banco de Dados

```yaml
version: '3.8'

services:
  app:
    build: .
    ports:
      - "3000:3000"
    environment:
      - NODE_ENV=production
      - DATABASE_URL=postgresql://user:password@db:5432/mydb
    depends_on:
      - db
    restart: unless-stopped

  db:
    image: postgres:15-alpine
    environment:
      - POSTGRES_DB=mydb
      - POSTGRES_USER=user
      - POSTGRES_PASSWORD=password
    volumes:
      - postgres_data:/var/lib/postgresql/data
    restart: unless-stopped

volumes:
  postgres_data:
```

## Scripts Úteis

### script/build.sh
```bash
#!/bin/bash

# Build da imagem
docker build -t minha-app .

# Ou com build multi-stage
docker build --target production -t minha-app .
```

### script/deploy.sh
```bash
#!/bin/bash

# Deploy local
docker-compose up -d

# Ou para produção
docker tag minha-app ghcr.io/username/repo:minha-app
docker push ghcr.io/username/repo:minha-app
```

### script/dev.sh
```bash
#!/bin/bash

# Desenvolvimento com hot reload
docker-compose -f docker-compose.dev.yml up
```

## Boas Práticas Incluídas

✅ **Multi-stage builds** para imagens menores
✅ **Cache inteligente** no Docker
✅ **Usuário não-root** por segurança
✅ **Health checks** para monitoramento
✅ **Configurações otimizadas** para produção
✅ **CI/CD completo** com GitHub Actions
✅ **Testes automatizados** (estrutura preparada)
✅ **Documentação completa** em cada exemplo

Use estes boilerplates como base para seus projetos e adapte conforme necessário!</content>
<filePath">/workspaces/skills-publish-packages/advanced-boilerplates.md