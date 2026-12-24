# ASTRA OS

**Um sistema operacional Linux baseado em Arch, leve, modular e altamente personalizável.**

O ASTRA OS combina **KDE Plasma sobre Wayland** com identidade visual Liquid Glass, transparência adaptativa e perfis de desempenho para equilibrar aparência e fluidez.

> **Estado atual:** protótipo de mídia live em desenvolvimento. A build da ISO e o smoke test de boot UEFI em QEMU/OVMF passaram no CI. Login efetivo no Plasma/Wayland, conectividade ponta a ponta, áudio, armazenamento, reinício/desligamento e hardware físico ainda não foram validados.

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
O GitHub Actions executa validação estrutural, constrói a ISO em um container Arch Linux, publica o artefato e verifica o checksum antes do boot UEFI em QEMU/OVMF. O smoke test atual confirma o alvo gráfico do systemd e que o serviço SDDM está ativo; não comprova que um usuário entrou numa sessão Plasma/Wayland. Consulte `docs/TESTING.md` para os critérios ainda pendentes. Não há alegação de compatibilidade com hardware físico.

## Desenvolvimento
O trabalho ocorre na branch `feat/astra-os-foundation` e no Pull Request #1. A branch `main` não foi alterada diretamente.

## Licença
A licença ainda será definida antes da primeira distribuição pública.
