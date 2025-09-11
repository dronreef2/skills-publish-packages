# 📦 Novo Projeto Docker Package - Template Pronto

## 🚀 Início Rápido

Para criar um novo projeto baseado neste template:

### 1. Criar Novo Repositório
```bash
# Clone este template
git clone https://github.com/dronreef2/skills-publish-packages.git meu-novo-projeto
cd meu-novo-projeto

# Remova arquivos desnecessários
rm -rf .git
rm docker-package-boilerplate.md
rm advanced-boilerplates.md

# Inicialize novo repositório
git init
```

### 2. Personalizar Arquivos

#### Atualizar .github/workflows/publish.yml
```yaml
# Linha 18: Atualize com seu username e nome do projeto
images: ghcr.io/SEU_USERNAME/meu-novo-projeto/app
```

#### Atualizar docker-compose.yml
```yaml
# Linha 4: Atualize o nome do serviço
services:
  meu-novo-projeto:  # ← Mude este nome
```

#### Atualizar README.md
```markdown
# Meu Novo Projeto

Substitua este conteúdo pela descrição do seu projeto.
```

### 3. Configurar GitHub Repository

1. **Crie um novo repositório** no GitHub
2. **Configure permissões**:
   - Vá em Settings → Actions → General
   - Em "Workflow permissions": selecione "Read and write permissions"
3. **Push inicial**:
```bash
git add .
git commit -m "Initial commit - Docker Package Template"
git branch -M main
git remote add origin https://github.com/SEU_USERNAME/SEU_REPO.git
git push -u origin main
```

## 📁 Arquivos Incluídos no Template

### ✅ Arquivos de Configuração
- `Dockerfile` - Configuração otimizada do container
- `nginx.conf` - Servidor web Nginx configurado
- `entrypoint.sh` - Script de inicialização
- `docker-compose.yml` - Orquestração local
- `.dockerignore` - Otimização de build

### ✅ CI/CD
- `.github/workflows/publish.yml` - Publicação automática no GHCR

### ✅ Aplicação de Exemplo
- `index.html` - Página web simples e responsiva

### ✅ Documentação
- `README.md` - Documentação completa do projeto

## 🎯 Próximos Passos Após Setup

1. **Personalize a aplicação**:
   - Edite `index.html` com seu conteúdo
   - Adicione seus arquivos estáticos (CSS, JS, imagens)

2. **Teste localmente**:
```bash
docker-compose up --build
# Acesse http://localhost:8080
```

3. **Faça deploy**:
   - Push para GitHub
   - A imagem será automaticamente publicada
   - Use: `docker run ghcr.io/SEU_USERNAME/SEU_REPO/app:latest`

## 🔧 Personalizações Comuns

### Adicionar Variáveis de Ambiente
```dockerfile
# No Dockerfile, adicione:
ENV NODE_ENV=production
ENV API_URL=https://api.exemplo.com
```

### Adicionar Volumes
```yaml
# No docker-compose.yml:
volumes:
  - ./data:/app/data
  - ./logs:/app/logs
```

### Adicionar Health Check Avançado
```yaml
# No docker-compose.yml:
healthcheck:
  test: ["CMD-SHELL", "curl -f http://localhost/health || exit 1"]
  interval: 30s
  timeout: 10s
  retries: 3
  start_period: 40s
```

## 📊 Monitoramento

### Logs
```bash
# Ver logs do container
docker-compose logs -f

# Ver logs do Nginx
docker exec -it container_name tail -f /var/log/nginx/access.log
```

### Health Check
- Endpoint: `http://localhost:8080/health`
- Retorna: `OK` se saudável

## 🚀 Deploy em Produção

### Usando Docker Run
```bash
docker run -d \
  --name meu-app \
  -p 8080:80 \
  ghcr.io/SEU_USERNAME/SEU_REPO/app:latest
```

### Usando Docker Compose (Produção)
```yaml
version: '3.8'
services:
  app:
    image: ghcr.io/SEU_USERNAME/SEU_REPO/app:latest
    ports:
      - "80:80"
    restart: unless-stopped
    environment:
      - NODE_ENV=production
```

## 🐛 Troubleshooting

### Container não inicia
```bash
# Ver logs detalhados
docker-compose logs

# Verificar se porta está ocupada
netstat -tulpn | grep :8080
```

### Imagem não publica
```bash
# Verificar workflow no GitHub Actions
# Verificar permissões do repositório
# Verificar se GITHUB_TOKEN tem permissões corretas
```

### Problemas de cache
```bash
# Limpar cache do Docker
docker system prune -a

# Rebuild sem cache
docker-compose build --no-cache
```

## 📈 Otimizações

### Reduzir tamanho da imagem
- Use multi-stage builds
- Use `.dockerignore` adequado
- Escolha base images Alpine

### Melhorar performance
- Configure cache headers
- Use CDN para assets estáticos
- Otimize imagens e arquivos

### Segurança
- Rode como usuário não-root
- Mantenha imagens atualizadas
- Use secrets para dados sensíveis

---

🎉 **Seu projeto Docker Package está pronto!** Comece desenvolvendo sua aplicação e faça push para ver a magia acontecer com GitHub Actions.</content>
<filePath">/workspaces/skills-publish-packages/setup-guide.md