# Programas do pós-install no macOS. Usado por ./instalar-mac.sh
# Para não instalar algo, comente a linha com #.

# Básico
brew "ansible"
brew "bash"            # o bash do macOS é o 3.2, antigo demais para alguns scripts
brew "git"
brew "wget"
brew "nano"
brew "tree"
brew "jq"
brew "htop"
brew "rsync"
brew "qpdf"
brew "dockutil"        # ícones do Dock
brew "zsh-autosuggestions"
brew "zsh-syntax-highlighting"

# DevOps e Kubernetes
brew "awscli"
brew "kubernetes-cli"
brew "helm"
brew "k9s"
brew "kind"
brew "minikube"
tap "hashicorp/tap", trusted: { formula: "terraform" }
brew "hashicorp/tap/terraform"

# Serviços (iniciam com o login)
brew "postgresql@18", restart_service: :changed   # a versão que o projeto er usa
brew "nginx", restart_service: :changed   # porta 8080

# Aplicativos
cask "docker-desktop"
cask "google-chrome"
cask "iterm2"          # terminal que divide a janela: Cmd+D (lado a lado), Cmd+Shift+D (em cima e embaixo)
cask "visual-studio-code"
cask "spotify"
cask "obs"
cask "reaper"          # gravação e edição de músicas

# Fontes
cask "font-noto-sans"
cask "font-noto-serif"
cask "font-liberation"
cask "font-dejavu"
