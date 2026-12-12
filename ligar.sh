#!/bin/bash
# Carinae Planilha — LIGA O REPOSITÓRIO PÚBLICO neste computador (Debian 13 / Ubuntu e derivados, amd64)
# Depois disto a Carinae Planilha aparece na loja Órbita (e em qualquer loja do Debian), instala-se com
# um clique e recebe as versões novas sozinha.
#
#   curl -fsSL https://leothemurphy.github.io/carinae-planilha/ligar.sh | sudo bash             ligar
#   curl -fsSL https://leothemurphy.github.io/carinae-planilha/ligar.sh | sudo bash -s -- --voltar   desligar (não desinstala a planilha)
set -euo pipefail
URL="https://leothemurphy.github.io/carinae-planilha"
FPR=D765A9C87C6FF55F315911AE9C1AD96840F6EE71
LISTA=/etc/apt/sources.list.d/carinaeos-planilha.list
CHAVE=/usr/share/keyrings/carinaeos-planilha.gpg
[ "$(id -u)" = 0 ] || { echo "Corra com sudo."; exit 1; }

if [ "${1:-}" = "--voltar" ]; then
    rm -f "$LISTA" "$CHAVE"
    apt-get -q update >/dev/null 2>&1 || true
    echo "Desligado: o repositório da Carinae Planilha."
    exit 0
fi

T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
curl -fsSL "$URL/carinaeos-planilha.gpg" -o "$T/chave.gpg"
[ "$(gpg --show-keys --with-colons "$T/chave.gpg" 2>/dev/null | awk -F: '/^fpr/{print $10; exit}')" = "$FPR" ] \
    || { echo "PAREI: a chave descarregada não é a da Carinae Planilha."; exit 1; }
install -D -m 644 "$T/chave.gpg" "$CHAVE"
echo "# Carinae Planilha — repositório do CarinaeOS ($URL)
deb [signed-by=$CHAVE] $URL estavel main" > "$LISTA"
apt-get -q update -o Dir::Etc::sourcelist="$LISTA" -o Dir::Etc::sourceparts=- -o APT::Get::List-Cleanup=0 >/dev/null
command -v appstreamcli >/dev/null && appstreamcli refresh --source=os --force >/dev/null 2>&1 || true
echo "Ligado. A Carinae Planilha está na loja Órbita (ou: sudo apt install carinae-planilha)."
