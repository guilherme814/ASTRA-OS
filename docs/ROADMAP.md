# ASTRA OS — Roadmap

## Fase 0 — Fundação (em andamento)
- [x] Definir princípios, camadas e metas de compatibilidade.
- [x] Criar branch isolada para desenvolvimento.
- [ ] Revisar perfil Archiso com a versão atual das ferramentas.
- [ ] Adicionar CI para validação estrutural.
- [ ] Definir licença e política de contribuição.

**Aceite:** documentação consistente e perfil mínimo validado em ambiente limpo.

## Fase 1 — ISO mínima inicializável
- Perfil Archiso reproduzível.
- Boot UEFI em máquina virtual.
- Ambiente live identificado como ASTRA.
- Rede e armazenamento básicos.
- Logs de boot e diagnóstico.
- Testes automatizados de integridade da ISO.

**Aceite:** ISO inicia em VM UEFI e permite testar rede, armazenamento e sessão live. Isso não significa suporte amplo a hardware físico.

## Fase 2 — Instalação e recuperação
- Instalador com confirmação explícita antes de particionar.
- Instalação em disco virtual.
- Boot do sistema instalado.
- Recuperação documentada e verificação de integridade.

**Aceite:** instalação e recuperação testadas em VMs descartáveis.

## Fase 3 — Desktop ASTRA
- Sessão Wayland leve.
- Painel, launcher, notificações e configurações.
- Perfis Essential, Balanced e Glass.
- Acessibilidade, teclado e escala de tela.

**Aceite:** funções principais disponíveis com efeitos desligados e consumo medido.

## Fase 4 — Compatibilidade e qualidade
- Matriz de hardware testada.
- Medição de RAM em idle, boot e responsividade.
- Testes em VMs e computadores físicos.
- Atualização, rollback e documentação de suporte.

**Aceite:** publicar requisitos mínimos reais, resultados e limitações conhecidas.

## Regra de qualidade
Não marcar uma etapa como concluída apenas porque o código foi escrito. Exigir logs, testes reproduzíveis e, quando aplicável, validação em VM ou hardware real. Nenhuma ISO será chamada de estável antes desses critérios.
