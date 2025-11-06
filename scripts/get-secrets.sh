#!/bin/bash

# Verifica que AWS CLI está instalado y configurado
if ! command -v aws &> /dev/null; then
    echo "Error: AWS CLI no está instalado"
    exit 1
fi

# Definir la región de AWS (puedes sobrescribir con variables de entorno)
AWS_REGION="us-east-1"  # Cambia esto a tu región o exportalo externamente
# Usa el mismo namespace que el script de subida por defecto. Puedes sobrescribir con
# export APP_NAME=... y export ENVIRONMENT=... antes de ejecutar.
APP_NAME="webdockerizada"
ENVIRONMENT="prueba"

echo -n > .env
# Asegúrate de que el archivo .env no existe o está vacío
echo -n > .env

# Función para obtener un secreto
get_secret() {
    local secret_name="$1"
    local full_secret_name="$APP_NAME/$ENVIRONMENT/$secret_name"
    
    echo "Obteniendo secreto: $secret_name"
    
    # Obtiene el valor del secreto y lo añade al archivo .env
    # Ejecuta aws y captura el valor
    local secret_value
    if ! secret_value=$(aws secretsmanager get-secret-value \
        --secret-id "$full_secret_name" \
        --query 'SecretString' \
        --output text \
        --region "$AWS_REGION" 2>/dev/null); then
        echo "Error al obtener el secreto: $secret_name (no existe o falta permiso)" >&2
        return 1
    fi

    # Evita escribir valores vacíos en .env
    if [[ -z "$secret_value" ]]; then
        echo "Error: secreto recuperado vacío para: $secret_name" >&2
        return 1
    fi

    echo "$secret_name=$secret_value" >> .env
}

# Lista de secretos a obtener
# Esta lista debe coincidir con las variables en tu .env
SECRETS=(

"FRONT_PORT"
"API_PORT"
"DB_HOST"
"DB_HOST_PORT"
"DB_PORT"
"DB_USER"
"DB_PASSWORD"
"DB_NAME"
"PGADMIN_HOST_PORT"
"PGADMIN_CONTAINER_PORT"
)

# Obtiene cada secreto y lo añade al archivo .env
for secret in "${SECRETS[@]}"; do
    get_secret "$secret"
done

echo "Archivo .env generado correctamente con los secretos de AWS"