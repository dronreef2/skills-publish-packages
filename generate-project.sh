#!/bin/bash

# 🚀 Docker Package Project Generator
# Script automatizado para criar novos projetos baseados no template

set -e

# Cores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Função para imprimir mensagens coloridas
print_info() {
    echo -e "${BLUE}ℹ️  $1${NC}"
}

print_success() {
    echo -e "${GREEN}✅ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠️  $1${NC}"
}

print_error() {
    echo -e "${RED}❌ $1${NC}"
}

# Verificar se estamos no diretório correto
check_directory() {
    if [ ! -f "Dockerfile" ] || [ ! -f ".github/workflows/publish.yml" ]; then
        print_error "Este script deve ser executado no diretório do template Docker Package"
        print_info "Certifique-se de estar no diretório correto com os arquivos do template"
        exit 1
    fi
}

# Solicitar informações do usuário
get_user_input() {
    print_info "Configurando novo projeto Docker Package..."

    read -p "📦 Nome do projeto: " PROJECT_NAME
    read -p "👤 Seu username do GitHub: " GITHUB_USERNAME
    read -p "🔗 Nome do repositório GitHub: " REPO_NAME
    read -p "🐳 Nome da imagem Docker: " IMAGE_NAME

    # Valores padrão
    PROJECT_NAME=${PROJECT_NAME:-"meu-projeto-docker"}
    GITHUB_USERNAME=${GITHUB_USERNAME:-"username"}
    REPO_NAME=${REPO_NAME:-"meu-repo"}
    IMAGE_NAME=${IMAGE_NAME:-"app"}

    print_success "Configuração recebida:"
    echo "  📦 Projeto: $PROJECT_NAME"
    echo "  👤 Username: $GITHUB_USERNAME"
    echo "  🔗 Repositório: $REPO_NAME"
    echo "  🐳 Imagem: $IMAGE_NAME"
}

# Atualizar arquivos de configuração
update_files() {
    print_info "Atualizando arquivos de configuração..."

    # Atualizar workflow do GitHub Actions
    sed -i "s|ghcr.io/dronreef2/publish-packages/game|ghcr.io/$GITHUB_USERNAME/$REPO_NAME/$IMAGE_NAME|g" .github/workflows/publish.yml

    # Atualizar docker-compose.yml
    sed -i "s/tic-tac-toe/$PROJECT_NAME/g" docker-compose.yml

    # Atualizar README.md
    sed -i "s/Publish to GitHub Packages/$PROJECT_NAME/g" README.md
    sed -i "s/Use GitHub Actions to publish your project to a Docker image./Projeto Docker Package automatizado/g" README.md
    sed -i "s/dronreef2/$GITHUB_USERNAME/g" README.md
    sed -i "s/publish-packages/$REPO_NAME/g" README.md

    print_success "Arquivos atualizados!"
}

# Limpar arquivos desnecessários
cleanup_files() {
    print_info "Limpando arquivos desnecessários..."

    rm -f docker-package-boilerplate.md
    rm -f advanced-boilerplates.md
    rm -f setup-guide.md
    rm -f generate-project.sh

    print_success "Arquivos limpos!"
}

# Inicializar novo repositório Git
init_git_repo() {
    print_info "Inicializando repositório Git..."

    rm -rf .git
    git init
    git add .
    git commit -m "Initial commit - Docker Package Project"

    print_success "Repositório Git inicializado!"
    print_warning "Não esqueça de configurar o remote origin:"
    echo "  git remote add origin https://github.com/$GITHUB_USERNAME/$REPO_NAME.git"
    echo "  git push -u origin main"
}

# Criar arquivo .env.example
create_env_example() {
    print_info "Criando arquivo .env.example..."

    cat > .env.example << EOF
# Configurações da aplicação
NODE_ENV=production
PORT=3000

# Banco de dados (se necessário)
# DATABASE_URL=postgresql://user:password@localhost:5432/dbname

# Outras configurações
# API_KEY=your_api_key_here
# SECRET_KEY=your_secret_key_here
EOF

    print_success "Arquivo .env.example criado!"
}

# Menu principal
show_menu() {
    echo
    print_info "🚀 Docker Package Project Generator"
    echo "=================================="
    echo "1) Configurar projeto completo"
    echo "2) Apenas atualizar configurações"
    echo "3) Limpar arquivos do template"
    echo "4) Sair"
    echo
}

# Função principal
main() {
    check_directory

    while true; do
        show_menu
        read -p "Escolha uma opção (1-4): " choice

        case $choice in
            1)
                get_user_input
                update_files
                create_env_example
                cleanup_files
                init_git_repo
                print_success "🎉 Projeto configurado com sucesso!"
                print_info "Próximos passos:"
                echo "  1. Crie um repositório no GitHub"
                echo "  2. Configure as permissões (Settings → Actions → General)"
                echo "  3. Execute: git remote add origin https://github.com/$GITHUB_USERNAME/$REPO_NAME.git"
                echo "  4. Execute: git push -u origin main"
                echo "  5. Teste: docker-compose up --build"
                break
                ;;
            2)
                get_user_input
                update_files
                print_success "Configurações atualizadas!"
                ;;
            3)
                cleanup_files
                print_success "Arquivos do template removidos!"
                ;;
            4)
                print_info "Saindo..."
                exit 0
                ;;
            *)
                print_error "Opção inválida. Tente novamente."
                ;;
        esac
        echo
    done
}

# Executar função principal
main "$@"</content>
<filePath">/workspaces/skills-publish-packages/generate-project.sh