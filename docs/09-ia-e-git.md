# 9. Usando IA com Git: onde o olho humano faz diferença

## 🧠 A analogia

A IA é um **ajudante de cozinha incrivelmente rápido**. Pica 50 cebolas por minuto. Mas às vezes corta o que não era para cortar, guarda a panela no lugar errado ou diz "pronto!" sem ter provado.

Você não precisa picar tão rápido quanto ele. Precisa **saber conferir**.

## Os 10 deslizes mais comuns da IA com Git

### 1. Cria branches demais
Uma branch por pedido, nomes automáticos (`ai-fix-3`, `feature-x7k2`), branches abandonadas pelo caminho.
**👤 Você:** diga no início qual branch usar e coloque a regra no [AGENTS.md](../AGENTS.md). De vez em quando, rode `git branch` e apague as que já foram mergeadas.

### 2. Não commita nos momentos certos
Horas de trabalho sem nenhum commit (sem save point!), ou um commit gigante com 40 arquivos no final.
**👤 Você:** a cada etapa que funcionar, peça: "funcionou, então faça um commit antes de seguirmos".

### 3. Mensagens de commit genéricas
`Update files`, `Fix bug`, `Changes`.
**👤 Você:** peça o padrão Conventional Commits e leia a mensagem antes de aceitar.

### 4. Mexe em coisas fora da tarefa
"Aproveitei e reorganizei o módulo de pagamentos." Você só pediu para mudar a cor de um botão.
**👤 Você:** confira `git diff --stat` (a lista de arquivos alterados). Apareceu arquivo inesperado? Pergunte por quê.

### 5. Commita o que não devia
`.env` com senhas, logs, `node_modules`, arquivos temporários.
**👤 Você:** tenha um `.gitignore` (veja o [deste repo](../.gitignore)) e olhe o `git status` antes de cada commit.

### 6. Usa comandos destrutivos para "resolver" problemas
`git reset --hard`, `git push --force`, `git clean -fd`: apagam trabalho sem volta.
**👤 Você:** proíba nas instruções. Se a IA sugerir um desses, pare e chame o dev.

### 7. Diz que terminou sem testar, ou "conserta" o teste em vez do código
Apaga o teste que falhava, comenta a verificação, marca como "pular".
**👤 Você:** pergunte "o que você mudou para o teste passar?" e veja se algum arquivo de teste foi alterado.

### 8. Resolve conflitos com confiança demais
Pode apagar o trabalho de outra pessoa sem avisar. Veja o [capítulo 6](06-merge-e-conflitos.md).
**👤 Você:** peça para explicar antes de resolver. Código que não é seu? Chame o dev.

### 9. Faz push ou merge direto na `main`
Se a ferramenta tiver permissão, ela pode fazer.
**👤 Você:** proíba nas instruções e peça para o dev **proteger as branches** no GitHub ([capítulo 12](12-protecao-de-branches.md)), para que nem você nem a IA consigam pular o PR.

> Neste repositório, o dono deu à IA **permissão explícita** para mergear uma série de PRs de exemplo. Mesmo assim, cada um passou pelas verificações e pela trava: a permissão não abre a porta trancada. Permissão é por tarefa e dada por uma pessoa, nunca algo que a IA assume sozinha.

### 10. Trabalha na branch errada
Começa a tarefa nova em cima da branch da tarefa anterior, misturando as duas.
**👤 Você:** comece todo pedido com "em qual branch estamos?".

## A rotina de 1 minuto antes de cada commit

Rode (ou peça para a IA rodar e mostrar):

```bash
git branch --show-current   # estou na branch certa?
git status                  # que arquivos mudaram?
git diff --stat             # quanto mudou em cada um?
```

E responda três perguntas:

1. Estou na branch certa?
2. Todos esses arquivos têm a ver com a tarefa?
3. Tem algo que parece senha, chave ou arquivo pessoal?

## Ensine as regras uma vez só

As ferramentas de IA leem um arquivo de instruções do projeto toda vez que começam a trabalhar:

- **Claude Code:** `CLAUDE.md`
- **Várias outras (Codex, Cursor, Copilot...):** `AGENTS.md`. Algumas têm também um arquivo próprio; veja a documentação da sua.

Este repositório tem os dois: o [AGENTS.md](../AGENTS.md) com as regras, e o [CLAUDE.md](../CLAUDE.md), que só aponta para ele. **Copie o AGENTS.md para o seu projeto** e ajuste junto com o dev.

## 👀 Veja neste repositório

Este guia foi escrito com ajuda de IA, e dá para ver isso no histórico: os commits têm a linha `Co-Authored-By: Claude`. Deixar claro o que a IA fez ajuda o revisor a saber onde olhar com mais atenção.

---

Anterior: [8. Regras de ouro](08-regras-de-ouro.md) · Próximo: [10. Cola](10-cola.md)
