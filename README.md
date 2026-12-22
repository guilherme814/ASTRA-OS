# ASTRA OS

**Um sistema operacional Linux baseado em Arch, leve, modular e altamente personalizável.**

O ASTRA OS combina **KDE Plasma sobre Wayland** com identidade visual Liquid Glass, transparência adaptativa e perfis de desempenho para equilibrar aparência e fluidez.

> **Estado atual:** protótipo de mídia live em desenvolvimento. O perfil Archiso e a automação de build estão preparados, mas a ISO ainda precisa ser construída e inicializada em uma VM antes de ser considerada testável.

## Direção técnica
- Base Arch Linux, alvo inicial x86_64/UEFI.
- KDE Plasma com KWin Wayland e SDDM.
- Sessão live temporária com usuário sem privilégios administrativos.
- NetworkManager e SDDM ativados durante a personalização da imagem live.
- Personalização ASTRA por temas, ícones e configurações — sem manter um fork do Plasma.
- Perfis planejados: Essential, Balanced e Glass.
- Serviços modulares, atualizações assinadas e segurança por padrão.

## Estrutura
- `docs/ARCHITECTURE.md`: arquitetura e decisão KDE.
- `docs/ROADMAP.md`: fases e critérios de aceite.
- `docs/BUILDING.md`: como construir a ISO localmente ou pelo Actions.
- `docs/TESTING.md`: testes e critérios de qualidade.
- `profiles/astra-minimal/`: perfil Archiso, pacotes e overlay do sistema live.
- `scripts/validate-profile.sh`: verificações estruturais e de sintaxe.
- `scripts/build-iso.sh`: construção local usando Archiso.

## Validação
O workflow do GitHub Actions foi configurado para executar verificações e tentar construir a ISO em um ambiente Arch Linux limpo, publicando o resultado como artefato temporário. A construção e o boot ainda precisam ser confirmados; não há alegação de compatibilidade com hardware físico.

## Desenvolvimento
O trabalho ocorre na branch `feat/astra-os-foundation` e no Pull Request #1. A branch `main` não foi alterada diretamente.

## Licença
A licença ainda será definida antes da primeira distribuição pública.
