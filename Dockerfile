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
