# 13. Desfazendo com segurança: a errata

## 🧠 A analogia

Uma receita errada entrou no livro oficial. Você tem dois jeitos de consertar:

- **Arrancar a página.** Parece limpo, mas quem já tinha copiado aquela página fica com um livro diferente do seu, e ninguém sabe o que aconteceu.
- **Escrever uma errata**: "a receita da página 12 voltou a ser a antiga". O erro e a correção ficam registrados, e todo mundo continua com o mesmo livro.

No Git, arrancar a página é `git reset --hard` + `git push --force`. A errata é o **`git revert`**. Em equipe, use a errata.

## 📖 O que é o revert

O `revert` cria um **commit novo que faz o contrário** de um commit antigo. Se o commit antigo apagou 11 linhas, o revert coloca as 11 linhas de volta. O histórico só cresce: nada é apagado, ninguém perde trabalho.

## Qual ferramenta usar em cada situação

| Situação | O que fazer | Perigo |
|---|---|---|
| Mexi num arquivo, **não commitei**, quero voltar ao que era | `git restore caminho/do/arquivo` | as mudanças desse arquivo somem |
| **Commitei, mas não fiz push**, e quero desfazer o commit | `git reset --soft HEAD~1` (desfaz o commit e mantém as mudanças nos arquivos) | baixo |
| **Já fiz push** ou **já foi mergeado** | `git revert <commit>` ou o botão **Revert** do PR | nenhum: é a errata |
| **Commitei uma senha ou chave** | avise o dev **na hora** e troque a senha | revert **não** resolve: a senha continua no histórico |

> 💡 Na dúvida entre dois comandos, escolha o que **não apaga nada**. Dá para desfazer um revert com outro revert. Não dá para desfazer um `reset --hard`.

## 🛠️ Na prática

**Desfazendo um PR inteiro já mergeado:** abra o PR no GitHub, role até o fim e clique em **Revert**. O GitHub cria uma branch e um PR novo, com a errata pronta. Esse PR passa por revisão e verificações como qualquer outro.

Pelo terminal:

```bash
gh pr revert 13          # cria o PR que desfaz o PR #13
git revert a1b2c3d       # cria um commit que desfaz o commit a1b2c3d
```

**Pedindo para a IA:**

> "O PR #13 removeu uma parte importante. Desfaça com **revert**, abrindo um PR novo para a `dev`. Não use `reset`, `--force` nem reescreva o histórico."

## 👀 Veja neste repositório

Uma errata de verdade, em dois PRs:

1. O [PR #13](https://github.com/viniciagoes/vibecoding_with_git/pull/13) "simplificou" a [cola](10-cola.md) e, junto, **removeu a tabela de comandos perigosos**. Os checks ficaram ✅, porque nenhum link quebrou. Mas o guia perdeu a informação mais importante daquela página. É o tipo de coisa que a IA faz quando pedem "deixa mais enxuto". Foi um exemplo feito de propósito.
2. O [PR #14](https://github.com/viniciagoes/vibecoding_with_git/pull/14) foi criado com o botão **Revert** e trouxe a tabela de volta.

Na [lista de commits da `dev`](https://github.com/viniciagoes/vibecoding_with_git/commits/dev), os dois aparecem em sequência: o erro e a errata. Ninguém precisou de `--force`.

**Bônus, também real:** enquanto montava este exemplo, a IA tentou apagar uma branch local com `git branch -D` (o "apagar à força"), que está na lista de comandos proibidos do [AGENTS.md](../AGENTS.md). A ferramenta barrou o comando, e a IA usou o `git branch -d`, que é o seguro. Regras escritas funcionam, mas só quando alguém (ou algo) confere.

## ⚠️ Cuidado

- **Check ✅ não quer dizer que está certo.** O #13 passou em todas as verificações e mesmo assim era um erro. Quem pega esse tipo de problema é a revisão humana.
- **A IA adora `reset --hard` e `--force` para "limpar" um erro.** Ela resolve o problema dela e cria um maior para o time. Peça revert sempre que o erro já saiu do seu computador.
- **Revert de um merge antigo pode dar conflito**, se o código mudou muito depois. Nesse caso, chame o dev.

---

Anterior: [12. Proteção de branches](12-protecao-de-branches.md) · Próximo: [14. Tags e releases](14-tags-e-releases.md)
