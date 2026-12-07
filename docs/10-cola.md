# 10. Cola: comandos e frases prontas

## O dia a dia

| Quero... | Comando | Ou peça para a IA |
|---|---|---|
| ver o que mudou | `git status` e `git diff` | "Mostre o status e explique o que mudou" |
| começar uma tarefa | `git switch dev`, `git pull`, `git switch -c feature/nome` | "Crie a branch `feature/nome` a partir da `dev` atualizada" |
| salvar (commit) | `git add <arquivos>` e `git commit -m "tipo: descrição"` | "Commite só os arquivos de X, com mensagem Conventional Commits" |
| enviar | `git push` | "Faça push da branch atual" |
| abrir PR | botão *Compare & pull request*, ou `gh pr create --base dev` | "Abra um PR para a `dev` usando o template. Não faça merge." |
| atualizar minha branch | `git fetch` e `git merge origin/dev` | "Traga as novidades da `dev` para a minha branch e me avise se houver conflito" |
| ver o histórico | `git log --oneline` | "Resuma os últimos 10 commits" |
| desfazer mudanças não salvas de UM arquivo | `git restore caminho/do/arquivo` | "Desfaça as mudanças não commitadas só no arquivo X" |
| desfazer algo que já foi enviado ou mergeado | `git revert <commit>`, ou o botão **Revert** do PR | "Desfaça o PR #N com revert, num PR novo. Não use reset nem --force" |
| marcar uma versão publicada | `gh release create v1.1.0 --target main --generate-notes` | "Rascunhe as notas da próxima release e sugira o número da versão. Não publique." |
| apagar branch já mergeada | `git branch -d nome` | "Liste minhas branches locais que já foram mergeadas na `dev`" |

## 🚫 Não rode sem o dev do lado

| Comando | Por quê |
|---|---|
| `git push --force` | sobrescreve o histórico no GitHub; pode apagar trabalho dos outros |
| `git reset --hard` | apaga mudanças não commitadas, sem volta |
| `git clean -fd` | apaga arquivos novos não salvos, sem volta |
| `git checkout .` ou `git restore .` | descarta **todas** as mudanças não commitadas |
| `git rebase` | reescreve o histórico; ótimo nas mãos certas |
| `git branch -D` | apaga uma branch mesmo sem merge |

## Frase pronta para começar qualquer sessão com IA

> "Antes de qualquer coisa: me diga em qual branch estamos, rode `git status` e confirme que não há mudanças pendentes. Siga as regras do AGENTS.md. Trabalhe só na branch `feature/X`, faça commits pequenos a cada etapa que funcionar, e não faça push, merge nem crie branches novas sem me perguntar."

## Frase pronta para terminar

> "Rode `git status` e `git diff --stat`, me mostre todos os arquivos alterados e explique em linguagem simples o que mudou em cada um. Aponte qualquer coisa de que você não tem certeza ou que o revisor deveria olhar com atenção."

---

Anterior: [9. Usando IA com Git](09-ia-e-git.md) · Próximo: [11. Issues](11-issues.md) · Veja também: [Glossário](glossario.md)
