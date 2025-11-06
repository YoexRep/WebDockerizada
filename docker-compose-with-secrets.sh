#!/bin/bash


# Ejecuta el script para obtener los secretos
./scripts/get-secrets.sh

# Verifica si la obtención de secretos fue exitosa
if [ $? -eq 0 ]; then
    # Ejecuta docker compose con los argumentos proporcionados
    docker compose "$@"
else
    echo "Error al obtener los secretos de AWS. No se puede ejecutar docker compose."
    exit 1
fi