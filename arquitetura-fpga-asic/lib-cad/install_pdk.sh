#!/usr/bin/env bash
# install_pdk.sh - Instala UM PDK aberto, escolhido por argumento.
#
# Uso:
#   ./install_pdk.sh <pdk>
#
# PDKs disponíveis:
#   sky130     SkyWater 130nm        (via volare / open_pdks)
#   gf180      GlobalFoundries 180nm (gf180mcu, via volare / open_pdks)
#   freepdk45  NCSU FreePDK45 45nm   (alternativa livre ao GPDK da Cadence)
#
# Variáveis opcionais:
#   PDK_ROOT       diretório de instalação (padrão: $HOME/pdks)
#   SKY130_VERSION hash do open_pdks para o sky130
#   GF180_VERSION  hash do open_pdks para o gf180mcu
#
# Obs.: GPDK045/090/180 da Cadence NÃO são de download livre (exigem licença
# ou Cadence University Program), por isso o script usa o FreePDK45.

set -euo pipefail

PDK_ROOT="${PDK_ROOT:-$HOME/pdks}"
SKY130_VERSION="${SKY130_VERSION:-bdc9412b3e468c102d01b7cf6337be06ec6e9c9a}"
GF180_VERSION="${GF180_VERSION:-0fe599b2afb6708d281543108caf8310912f54af}"
VENV_DIR="$PDK_ROOT/.venv-volare"

usage() {
    sed -n '2,19p' "$0" | sed 's/^# \{0,1\}//'
    exit "${1:-1}"
}

log()  { printf '\033[1;32m[+]\033[0m %s\n' "$*"; }
err()  { printf '\033[1;31m[x]\033[0m %s\n' "$*" >&2; }

need() {
    command -v "$1" >/dev/null 2>&1 || { err "Dependência ausente: $1"; exit 1; }
}

setup_volare() {
    need python3
    mkdir -p "$PDK_ROOT"
    if [ ! -x "$VENV_DIR/bin/volare" ]; then
        log "Criando venv e instalando volare em $VENV_DIR"
        python3 -m venv "$VENV_DIR"
        "$VENV_DIR/bin/pip" install --quiet --upgrade pip
        "$VENV_DIR/bin/pip" install --quiet volare
    fi
}

install_volare_pdk() {
    local family="$1" version="$2"
    setup_volare
    log "Instalando $family (versão $version) em $PDK_ROOT"
    "$VENV_DIR/bin/volare" enable --pdk "$family" --pdk-root "$PDK_ROOT" "$version"
}

install_sky130() {
    install_volare_pdk sky130 "$SKY130_VERSION"
    echo
    log "Pronto. Configure o ambiente:"
    echo "  export PDK_ROOT=$PDK_ROOT"
    echo "  export PDK=sky130A"
}

install_gf180() {
    install_volare_pdk gf180mcu "$GF180_VERSION"
    echo
    log "Pronto. Configure o ambiente:"
    echo "  export PDK_ROOT=$PDK_ROOT"
    echo "  export PDK=gf180mcuD   # ou gf180mcuA/B/C conforme a pilha de metais"
}

install_freepdk45() {
    need git
    mkdir -p "$PDK_ROOT"
    local dest="$PDK_ROOT/freepdk45"
    if [ -d "$dest/.git" ]; then
        log "FreePDK45 já existe, atualizando..."
        git -C "$dest" pull --ff-only
    else
        log "Clonando FreePDK45 em $dest"
        git clone --depth 1 https://github.com/mflowgen/freepdk-45nm.git "$dest"
    fi
    echo
    log "Pronto. Configure o ambiente:"
    echo "  export FREEPDK45=$dest"
}

# ---- main ------------------------------------------------------------------
if [ "$#" -ne 1 ]; then
    err "Informe exatamente um PDK."
    usage 1
fi

case "${1,,}" in
    sky130|skywater|sky130a) install_sky130 ;;
    gf180|gf180mcu|globalfoundries) install_gf180 ;;
    freepdk45|gpdk|nangate) install_freepdk45 ;;
    -h|--help|help) usage 0 ;;
    *) err "PDK desconhecido: $1"; usage 1 ;;
esac
