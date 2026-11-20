#!/usr/bin/env bash
set -euo pipefail

# ============================================================
# EDITE AQUI: nome da pasta principal do projeto
# Exemplo: somador, ula, neander etc.
# ============================================================
PROJECT_NAME="sequential"

# Cria a estrutura no diretório atual, dentro de PROJECT_NAME.
ROOT_DIR="./${PROJECT_NAME}"

# Pastas do projeto
DIRECTORIES=(
    "backend/layout"
    "backend/synthesis/constraints"
    "backend/synthesis/deliverables"
    "backend/synthesis/reports"
    "backend/synthesis/scripts"
    "backend/synthesis/scripts/common"
    "backend/synthesis/work"
    "frontend"
)

echo "Criando a estrutura do projeto: ${ROOT_DIR}"

# Cria a pasta principal e todas as subpastas.
mkdir -p "${ROOT_DIR}"

for directory in "${DIRECTORIES[@]}"; do
    mkdir -p "${ROOT_DIR}/${directory}"

    # O Git não versiona pastas vazias.
    # Este arquivo mantém cada pasta na estrutura do repositório.
    cat > "${ROOT_DIR}/${directory}/pass.txt" <<EOF
Pasta: ${directory}
Arquivo marcador para manter esta pasta no Git.
EOF

    echo "Criada: ${ROOT_DIR}/${directory}"
done

echo
echo "Estrutura criada com sucesso!"
echo "Projeto localizado em: ${ROOT_DIR}"
