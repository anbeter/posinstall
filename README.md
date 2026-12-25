# Fedora/Ubuntu Post Install

Projeto Ansible para configurar uma workstation de desenvolvimento.

## Estrutura

- Fedora Workstation
- Ubuntu Desktop
- Docker
- Git
- PostgreSQL
- Google Chrome
- VS Code
- Terraform
- AWS CLI
- kubectl
- Helm
- k9s
- Kind
- Minikube

## Requisitos

- Fedora 44+ ou Ubuntu 24.04+
- sudo
- Git

## Instalação

```bash
./install-ansible.sh
```

## Executando

```bash
ansible-playbook playbooks/site.yml --ask-become-pass
```

Ou apenas uma categoria:

```bash
ansible-playbook playbooks/site.yml --tags docker
```

## macOS

Os programas ficam no `Brewfile` e as configurações (git, zsh, aliases) em `playbooks/macos.yml`.
Não use o `playbooks/site.yml` no Mac: ele é só para Linux.

```bash
./instalar-mac.sh            # tudo
./instalar-mac.sh apps       # só os programas
./instalar-mac.sh config     # só as configurações
./instalar-mac.sh verificar  # mostra o que falta, sem mudar nada
```
