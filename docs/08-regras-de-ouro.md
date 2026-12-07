# 8. Regras de ouro para trabalhar com um dev (sem atrapalhar)

O dev não é um obstáculo: é o chef que garante que nada cru chegue ao salão. Seguindo estas regras, ele passa a confiar mais no seu trabalho, e você ganha mais autonomia.

## Antes de começar

1. **Pergunte qual é o fluxo do projeto.** Quais são as branches fixas? Para onde abro PR? Quem faz merge? Escreva as respostas nas instruções da IA ([AGENTS.md](../AGENTS.md)).
2. **Comece sempre da `dev` atualizada.** `git switch dev` e `git pull` antes de criar sua branch.
3. **Uma tarefa = uma branch.**

## Durante

4. **Commits pequenos, com mensagens que explicam.** Nada de `update`.
5. **Commite antes de mudanças grandes.** É o seu botão de desfazer.
6. **Nunca commite segredos** (senhas, chaves de API, `.env`). Se acontecer, **avise o dev na hora**: apagar no commit seguinte não resolve, porque o histórico guarda tudo.
7. **Não mexa no que não é da sua tarefa.** A IA adora "aproveitar e melhorar" outros arquivos. Isso deixa o PR gigante e difícil de revisar.
8. **Faça push no fim do dia.** Computador quebra, é roubado, cai café.

## Na hora de entregar

9. **Sempre via PR.** Nunca push direto em `dev`, `hom` ou `main`.
10. **Teste antes de abrir o PR.** "A IA disse que funciona" não é teste.
11. **Descreva o PR:** o que mudou, por quê, como testar e onde você ficou em dúvida.
12. **Espere a aprovação para fazer merge.** Mesmo que o GitHub deixe clicar. Mesmo que pareça urgente.
13. **Check vermelho ❌ = não está pronto.**

## Comunicação

14. **Na dúvida, pergunte antes.** 5 minutos de pergunta economizam 2 horas desfazendo.
15. **Errou? Avise rápido.** Todo mundo já fez um push errado. O problema é esconder. Para desfazer o que já foi enviado, use **revert** ([capítulo 13](13-desfazendo-com-seguranca.md)).
16. **Nunca use `--force` ou `reset --hard` sem o dev do lado.** São os comandos que apagam trabalho de verdade. Veja a lista completa na [cola](10-cola.md).

## O que o dev agradece

- PRs que dá para revisar em 10 minutos.
- Branches apagadas depois do merge.
- Descrições honestas: "não entendi bem essa parte que a IA fez".
- Não precisar caçar o seu trabalho em 15 branches diferentes.

## 👀 Veja neste repositório

O guia [CONTRIBUTING.md](../CONTRIBUTING.md) aplica estas regras a este próprio repositório. E o [template de PR](../.github/pull_request_template.md) tem um checklist com as mais importantes. Ele aparece sozinho toda vez que alguém abre um PR aqui.

---

Anterior: [7. GitHub Actions](07-github-actions.md) · Próximo: [9. Usando IA com Git](09-ia-e-git.md)
