# ASTRA OS — Roadmap

## Fase 0 — Fundação (em andamento)
- [x] Definir princípios, camadas e metas de compatibilidade.
- [x] Criar branch isolada para desenvolvimento.
- [x] Criar perfil Archiso inicial para x86_64/UEFI e KDE Plasma.
- [x] Adicionar overlay de usuário live, SDDM e presets de serviços.
- [x] Configurar CI para validação estrutural e tentativa de build da ISO.
- [ ] Confirmar execução bem-sucedida do CI e resolver falhas reais.
- [ ] Definir licença e política de contribuição.

**Aceite:** documentação consistente, perfil construído em ambiente limpo e artefato rastreável.

## Fase 1 — ISO live inicializável
- [x] Definir perfil Archiso reproduzível e script de build local.
- [ ] Construir ISO com sucesso no CI.
- [ ] Inicializar em VM UEFI.
- [ ] Confirmar login automático na sessão KDE Plasma Wayland.
- [ ] Testar rede, áudio, armazenamento, reinício e desligamento.
- [ ] Registrar checksum, tamanho e logs de build/boot.

**Aceite:** ISO inicia em VM UEFI e permite testar a sessão live. Isso não significa suporte amplo a hardware físico nem instalador pronto.

## Fase 2 — Instalação e recuperação
- Instalador com confirmação explícita antes de particionar.
- Instalação em disco virtual descartável.
- Boot do sistema instalado.
- Recuperação documentada e verificação de integridade.

**Aceite:** instalação e recuperação testadas em VMs descartáveis. Nenhum particionamento automático sem confirmação.

## Fase 3 — Desktop ASTRA
- Identidade visual, painel, launcher, notificações e configurações.
- Perfis Essential, Balanced e Glass com detecção de capacidade gráfica.
- Acessibilidade, teclado e escala de tela.
- Medição de RAM, boot e responsividade.

**Aceite:** funções principais disponíveis com efeitos desligados e consumo medido.

## Fase 4 — Compatibilidade e qualidade
- Matriz de hardware testada.
- Testes em VMs e computadores físicos.
- Atualização, rollback e documentação de suporte.
- Requisitos mínimos publicados com base em medições.

**Aceite:** publicar resultados reproduzíveis e limitações conhecidas.

## Regra de qualidade
Não marcar uma etapa como concluída apenas porque o código foi escrito. Exigir logs, testes reproduzíveis e, quando aplicável, validação em VM ou hardware real. Nenhuma ISO será chamada de estável antes desses critérios.
