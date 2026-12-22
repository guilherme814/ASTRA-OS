# ASTRA OS — Arquitetura inicial

## Princípios
1. Leve por padrão: serviços, animações e efeitos não essenciais são opcionais.
2. Modularidade: base, sessão gráfica, Plasma, aplicações e manutenção são camadas separadas.
3. Compatibilidade honesta: dispositivos suportados só são declarados após testes.
4. Reprodutibilidade: versões, pacotes e processos de build devem ser rastreáveis.
5. Recuperabilidade: logs, modo de recuperação e documentação fazem parte do produto.
6. Segurança: privilégios mínimos, atualizações assinadas e nenhuma telemetria invasiva por padrão.

## Camadas

| Camada | Responsabilidade | Diretriz |
|---|---|---|
| Boot | UEFI e carregamento do kernel | systemd-boot; alvo inicial x86_64 |
| Kernel | Hardware, processos e memória | Kernel Arch; avaliar LTS após testes |
| Base | systemd, pacman e utilitários | Conjunto mínimo de pacotes |
| Hardware | Rede, áudio, gráficos e energia | NetworkManager, PipeWire e drivers livres |
| Sessão | Login e compositor | SDDM e KDE Plasma com KWin Wayland |
| Desktop | Painel, launcher, notificações e configurações | Plasma customizado com identidade ASTRA |
| Apps | Arquivos, terminal e utilitários | Dolphin, Konsole e seleção modular |
| Gestão | Atualização, recuperação e diagnóstico | Ferramentas auditáveis |

## Decisão de desktop: KDE Plasma

O ambiente gráfico oficial será **KDE Plasma**, em vez de criar um shell gráfico do zero. Isso reduz o custo de manutenção e aproveita um desktop maduro, configurável e com boa integração Wayland.

A identidade ASTRA será construída sobre o Plasma:
- Tema visual próprio, cores, ícones, cursores e decoração de janelas.
- Painel e menu adaptados à identidade ASTRA.
- Configurações e atalhos predefinidos.
- Efeitos KWin selecionados conforme capacidade do hardware.
- Aplicativos padrão enxutos e substituíveis.

Não será mantido um fork do Plasma inicialmente. Personalizações devem ser distribuídas como temas, configurações e componentes separados, facilitando atualizações de segurança.

## Perfis de desempenho

- **Essential:** animações e blur desligados; transparência mínima.
- **Balanced:** transparência limitada e animações curtas.
- **Glass:** efeitos visuais completos quando GPU e compositor suportarem.

A interface deve continuar legível com efeitos desligados, escala ampliada e navegação por teclado. O perfil visual não deve alterar serviços críticos nem comprometer acessibilidade.

## Primeira mídia live

O primeiro marco não é uma instalação no disco: é uma mídia live descartável, inicializada por UEFI. O perfil atual usa SDDM para abrir a sessão Plasma Wayland com um usuário temporário sem senha reutilizável e sem privilégios administrativos por padrão. NetworkManager e SDDM são habilitados por presets do systemd.

A mídia live serve para validar boot, sessão, rede, áudio e armazenamento. Ela não deve ser usada como sistema de produção nem ser anunciada como compatível com todo hardware.

## Hardware
- Alvo inicial: x86_64 com UEFI.
- BIOS legado, ARM e drivers específicos ficam fora do primeiro marco.
- Detectar memória, GPU, armazenamento e firmware; recomendar perfil sem prometer suporte universal.
- Drivers proprietários opcionais e documentados.
- Plasma Wayland será o caminho principal; avaliar sessão X11 apenas se a disponibilidade dos pacotes e a compatibilidade exigirem.

## Segurança e atualizações
- Atualizações via pacman e repositórios assinados.
- Nenhum script remoto executado sem validação.
- Serviços de rede mínimos; SSH não é habilitado por padrão na mídia live.
- Logs locais e ferramentas de diagnóstico transparentes.
- Backup e recuperação documentados antes de atualizações grandes.

## Estrutura prevista
```text
astra-os/
├── docs/
├── profiles/astra-minimal/
│   └── airootfs/
├── packages/{base,desktop,optional}/
├── branding/
├── scripts/
├── tests/
└── .github/workflows/
```

Expandir a estrutura quando houver código real para cada módulo; evitar abstrações prematuras.

## Decisões abertas
- Instalador gráfico e particionamento.
- Kernel LTS e drivers.
- Política de atualização e rollback.
- Perfis visuais implementados e detecção de hardware.
- Licença e política de contribuição.
