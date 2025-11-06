#!/bin/bash



#Asegurate de que tenga los permissos de ejecucion 
   #   chmod +x scripts/upload-secrets.sh scripts/get-secrets.sh docker-compose-with-secrets.sh

#Corre este comando para subir los secretos del archivo .env a AWS Secrets Manager
    #  ./scripts/upload-secrets.sh


# Verifica que AWS CLI está instalado y configurado
if ! command -v aws &> /dev/null; then
    echo "Error: AWS CLI no está instalado"
    exit 1
fi

# Definir la región de AWS
AWS_REGION="us-east-1"  # Cambia esto a tu región
APP_NAME="webdockerizada"
ENVIRONMENT="prueba"

# Función para crear o actualizar un secreto
create_or_update_secret() {
    local secret_name="$1"
    local secret_value="$2"
    local full_secret_name="$APP_NAME/$ENVIRONMENT/$secret_name"

    echo "Creando/actualizando secreto: $secret_name"
    
    # Intenta crear el secreto, si ya existe lo actualiza
    if aws secretsmanager describe-secret --secret-id "$full_secret_name" --region "$AWS_REGION" &> /dev/null; then
        aws secretsmanager update-secret \
            --secret-id "$full_secret_name" \
            --secret-string "$secret_value" \
            --region "$AWS_REGION"
    else
        aws secretsmanager create-secret \
            --name "$full_secret_name" \
            --description "Secreto para $secret_name" \
            --secret-string "$secret_value" \
            --region "$AWS_REGION"
    fi
}

# Lee el archivo .env y sube cada variable como un secreto individual
while IFS='=' read -r key value; do
    # Ignora líneas vacías y comentarios
    if [[ -n "$key" && ! "$key" =~ ^[[:space:]]*# ]]; then
        # Elimina espacios en blanco y comillas
        key=$(echo "$key" | tr -d ' "'"'")
        value=$(echo "$value" | tr -d ' "'"'")
        
        if [[ -n "$value" ]]; then
            create_or_update_secret "$key" "$value"
        fi
    fi
done < .env

echo "Todos los secretos han sido subidos correctamente a AWS Secrets Manager"