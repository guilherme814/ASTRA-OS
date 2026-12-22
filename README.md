# ASTRA OS

**Um sistema operacional Linux baseado em Arch, leve, modular e altamente personalizável.**

O ASTRA OS combina **KDE Plasma** com identidade visual Liquid Glass, animações discretas e transparência adaptativa, sem sacrificar desempenho em computadores modestos.

> **Estado atual:** fundação inicial em desenvolvimento. Ainda não há ISO validada nem instalação certificada em hardware físico.

## Direção técnica
- Base Arch Linux, alvo inicial x86_64/UEFI.
- KDE Plasma como desktop oficial, com KWin Wayland.
- Personalização ASTRA por temas, ícones, configurações e componentes Plasma — sem manter um fork do desktop.
- Perfis Essential, Balanced e Glass para adaptar efeitos ao hardware.
- Serviços e aplicativos modulares, segurança por padrão e atualizações rastreáveis.

## Estrutura
- `docs/ARCHITECTURE.md`: arquitetura e decisão KDE.
- `docs/ROADMAP.md`: fases e critérios de aceite.
- `profiles/astra-minimal/`: perfil Archiso inicial com desktop Plasma.
- `scripts/validate-profile.sh`: verificações estruturais.

## Estado de validação
O perfil e os pacotes ainda precisam ser verificados com a versão atual do Archiso e dos repositórios Arch. A ISO deverá ser construída e testada em máquina virtual antes de qualquer alegação de compatibilidade física.

## Desenvolvimento
A branch `main` permanece protegida de alterações diretas. O trabalho está em branch separada e será proposto por Pull Request.

## Licença
A licença do projeto ainda será definida antes da primeira distribuição pública.
