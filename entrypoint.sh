#!/bin/sh

# Ajustar permissões em runtime (apenas se necessário)
if [ ! -d /run/nginx ]; then
    mkdir -p /run/nginx
fi

# Iniciar Nginx
exec nginx -g "daemon off;"