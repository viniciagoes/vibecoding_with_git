# 4. dev, hom e main: cozinha de testes, degustação e salão

## 🧠 A analogia

Num bom restaurante, um prato novo não vai direto para o cliente:

1. **Cozinha de testes (`dev`)**: onde as receitas novas de todo mundo se encontram pela primeira vez. Pode dar errado. É para isso que ela existe.
2. **Degustação (`hom`)**: o chef e o dono provam como se fossem clientes. "Hom" vem de **homologação**, que quer dizer "aprovar".
3. **Salão (`main`)**: o que o cliente de verdade come. É a **produção**. Aqui não se improvisa.

## 📖 O que é

São branches fixas, que nunca são apagadas. Cada uma costuma estar ligada a uma versão do sistema no ar:

| Branch | Ambiente | Quem usa | Pode quebrar? |
|---|---|---|---|
| `dev` | desenvolvimento | a equipe | às vezes, e tudo bem |
| `hom` | homologação | quem testa e aprova | não deveria |
| `main` | produção | os clientes | **nunca** |

> ⚠️ **Confusão comum:** o ambiente de homologação também é chamado de **"staging"**. Não tem nada a ver com a *staging area* do `git add` (capítulo 2). Mesma palavra, coisas diferentes.

## O caminho de uma mudança

```
feature/sua-tarefa ──PR──▶ dev ──PR──▶ hom ──PR──▶ main
      (você)           (dev revisa)  (alguém testa)  (vai pro ar)
```

- Você **só** abre PR da sua branch para a `dev`.
- Quem leva `dev → hom → main` normalmente é o desenvolvedor (ou alguém que ele combinar).
- Ninguém commita direto em `dev`, `hom` ou `main`.

**E se algo quebrar em produção?** Existe o **hotfix**: uma branch `hotfix/...` criada a partir da `main` para uma correção urgente. É decisão do dev, nunca da IA.

## 👀 Veja neste repositório

- Na [aba Branches](https://github.com/viniciagoes/vibecoding_with_git/branches) estão `dev`, `hom` e `main`.
- Este repo tem uma Action que **avisa sobre atalhos**: ela fica ❌ se um PR para `hom` não vier da `dev`, ou se um PR para `main` não vier da `hom` (ou de um `hotfix/`). Veja o arquivo [conferir-caminho-do-pr.yml](../.github/workflows/conferir-caminho-do-pr.yml).
- **Compare dois PRs de verdade:**
  - ❌ [PR #2](https://github.com/viniciagoes/vibecoding_with_git/pull/2) tentou levar a `dev` direto para a `main`, pulando a degustação. A Action avisou com ❌ em *Conferir caminho do PR*... **e o merge foi feito mesmo assim.** Na época, nada no repositório transformava esse aviso numa trava.
  - ✅ [PR #3](https://github.com/viniciagoes/vibecoding_with_git/pull/3) fez o caminho certo, da `dev` para a `hom`.
- Esse erro do guia foi registrado na [Issue #8](https://github.com/viniciagoes/vibecoding_with_git/issues/8) e corrigido por um PR. É o fluxo funcionando: alguém percebe um problema, anota, e a correção passa pela revisão.
- Repare que a página inicial do repositório mostra a `main`. Uma novidade só aparece lá depois de passar por `dev` e `hom`.

## "Minha dev está X commits atrás da main?!"

Se você abrir a `dev` no GitHub, pode ver um aviso como *This branch is 4 commits behind main*. Calma: **o conteúdo é o mesmo.**

Toda vez que um PR de promoção é mergeado (`dev → hom`, `hom → main`), o GitHub cria um **commit de merge**, uma espécie de assinatura dizendo "isto entrou aqui, nesta data". Essa assinatura existe só na branch que recebeu. Na cozinha, é o maître assinando o livro do salão: "prato aprovado e servido em 7/12". O livro da cozinha de testes não tem essa assinatura, mas as receitas são idênticas.

- É normal e não quebra nada.
- Alguns times fazem de vez em quando um PR `main → dev` (chamado de *back-merge*) para deixar os históricos iguais. É decisão do dev.
- **Não deixe a IA "consertar" isso com `reset` ou `--force`.** Não há nada quebrado para consertar.

## ⚠️ Cuidado

Nem todo projeto usa esses nomes. Alguns usam `develop`, `staging`, `master`; alguns só têm a `main`. **Pergunte ao dev qual é o fluxo do projeto** antes de começar e escreva a resposta nas instruções da IA ([AGENTS.md](../AGENTS.md)).

---

Anterior: [3. Branches](03-branches.md) · Próximo: [5. Pull Requests](05-pull-requests.md)
