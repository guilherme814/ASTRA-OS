# ASTRA OS

**Um sistema operacional Linux baseado em Arch, leve, modular e altamente personalizável.**

O ASTRA OS busca oferecer uma experiência moderna com identidade visual Liquid Glass, animações discretas e transparência opcional, sem sacrificar desempenho ou compatibilidade com computadores modestos.

> **Estado atual:** fundação inicial do projeto. Este repositório ainda não contém uma imagem ISO validada. Esta branch estabelece arquitetura, critérios técnicos e o primeiro perfil de construção.

## Objetivos
- Base Arch Linux, com componentes selecionáveis e atualizáveis.
- Modo essencial de baixo consumo para hardware antigo.
- Interface moderna e modular, com efeitos visuais que podem ser desligados.
- Inicialização, instalação e recuperação documentadas.
- Segurança por padrão, atualizações reproduzíveis e testes automatizados.
- Suporte inicial x86_64; outras arquiteturas só serão anunciadas após validação.

## Estrutura
- `docs/ARCHITECTURE.md`: arquitetura e decisões técnicas.
- `docs/ROADMAP.md`: fases, critérios de aceite e prioridades.
- `profiles/astra-minimal/`: primeiro perfil de construção com Archiso.

## Desenvolvimento
A branch `main` deve permanecer estável. Mudanças entram por branches de trabalho e pull requests.

## Estado de validação
Nenhuma ISO, instalação em hardware real ou compatibilidade ampla foi certificada ainda. O primeiro marco é validar o perfil em máquina virtual, automatizar verificações e só então produzir uma ISO de teste.

## Licença
A licença do projeto ainda será definida antes da primeira distribuição pública.
