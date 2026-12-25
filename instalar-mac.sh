#!/bin/bash
# Pós-install no macOS.
#
#   ./instalar-mac.sh            instala os programas e aplica as configurações
#   ./instalar-mac.sh apps       só os programas (Brewfile)
#   ./instalar-mac.sh config     só git, zsh e aliases (Ansible)
#   ./instalar-mac.sh verificar  mostra o que falta instalar, sem mudar nada
set -euo pipefail

cd "$(cd "$(dirname "$0")" && pwd)"
modo="${1:-tudo}"

case "$modo" in
    tudo|apps|config|verificar) ;;
    *) sed -n '2,7p' "$0" | sed 's/^# \{0,1\}//'; exit 1 ;;
esac
[[ "$(uname -s)" == Darwin ]] || { echo "Este script é só para macOS." >&2; exit 1; }
[[ "$(id -u)" != 0 ]] || { echo "Rode sem sudo: a senha é pedida quando precisar." >&2; exit 1; }

achar_brew() {
    local b
    for b in /opt/homebrew/bin/brew /usr/local/bin/brew; do
        if [[ -x "$b" ]]; then eval "$("$b" shellenv)"; return 0; fi
    done
    return 1
}

if ! achar_brew; then
    if [[ "$modo" == verificar || "$modo" == config ]]; then
        echo "O Homebrew ainda não está instalado. Rode: ./instalar-mac.sh" >&2; exit 1
    fi
    echo "Instalando o Homebrew..."
    instalador=$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)
    /bin/bash -c "$instalador"
    achar_brew || { echo "O Homebrew não foi encontrado após a instalação." >&2; exit 1; }
fi

if [[ "$modo" == verificar ]]; then
    brew bundle check --verbose --no-upgrade --file=Brewfile
    exit
fi

falhou=0
if [[ "$modo" == tudo || "$modo" == apps ]]; then
    echo "Instalando os programas do Brewfile..."
    brew bundle install --no-upgrade --file=Brewfile || falhou=1
fi

if [[ "$modo" == tudo || "$modo" == config ]]; then
    command -v ansible-playbook > /dev/null || {
        echo "O Ansible não foi instalado; veja os erros acima." >&2; exit 1; }
    echo "Aplicando as configurações..."
    ansible-playbook playbooks/macos.yml
fi

if (( falhou )); then
    echo "Alguns programas falharam (veja acima). Rode de novo para tentar só os que faltam." >&2
    exit 1
fi
echo "Pronto! Abra uma nova janela do iTerm2 para carregar as configurações."
