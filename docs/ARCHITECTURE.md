# ASTRA OS — Arquitetura inicial

## Princípios
1. Leve por padrão: serviços, animações e efeitos não essenciais são opcionais.
2. Modularidade: base, sessão gráfica, shell, aplicações e manutenção são camadas separadas.
3. Compatibilidade honesta: dispositivos suportados só são declarados após testes.
4. Reprodutibilidade: versões, pacotes e processos de build devem ser rastreáveis.
5. Recuperabilidade: logs, modo de recuperação e documentação fazem parte do produto.
6. Segurança: privilégios mínimos, atualizações assinadas e nenhuma telemetria invasiva por padrão.

## Camadas

| Camada | Responsabilidade | Diretriz |
|---|---|---|
| Boot | UEFI e carregamento do kernel | systemd-boot no primeiro alvo UEFI |
| Kernel | Hardware, processos e memória | Kernel Arch; avaliar LTS como opção |
| Base | systemd, pacman e utilitários | Conjunto mínimo de pacotes |
| Hardware | Rede, áudio, gráficos e energia | Serviços ativados conforme necessidade |
| Sessão | Wayland e compositor | Sessão leve; efeitos adaptativos |
| Shell ASTRA | Painel, launcher, notificações e configurações | Componentes independentes |
| Apps | Navegador, arquivos, terminal e loja | Seleção modular |
| Gestão | Atualização, recuperação e diagnóstico | Ferramentas auditáveis |

## Estratégia de interface
- **Essential:** sem blur, transparência ou animações.
- **Balanced:** transparência limitada e animações curtas.
- **Glass:** efeitos completos quando GPU e compositor suportarem.

A interface deve continuar legível com efeitos desligados, escala ampliada e navegação por teclado.

## Hardware
- Alvo inicial: x86_64 com UEFI.
- BIOS legado, ARM e drivers específicos ficam fora do primeiro marco.
- Detectar memória, GPU, armazenamento e firmware; recomendar perfil sem prometer suporte universal.
- Drivers proprietários opcionais e documentados.

## Segurança e atualizações
- Atualizações via pacman e repositórios assinados.
- Nenhum script remoto executado sem validação.
- Serviços de rede mínimos e firewall configurável.
- Logs locais e ferramentas de diagnóstico transparentes.
- Backup e recuperação documentados antes de atualizações grandes.

## Estrutura prevista
```text
astra-os/
├── docs/
├── profiles/astra-minimal/
├── packages/{base,desktop,optional}/
├── branding/
├── scripts/
├── tests/
└── .github/workflows/
```

Expandir a estrutura quando houver código real para cada módulo; evitar abstrações prematuras.

## Decisões abertas
- Compositor/sessão gráfica padrão.
- Shell próprio versus shell existente customizado.
- Instalador gráfico e particionamento.
- Kernel LTS e drivers.
- Política de atualização e rollback.
- Licença e política de contribuição.
