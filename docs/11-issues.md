# 11. Issues: a comanda do pedido

## 🧠 A analogia

Num restaurante organizado, ninguém cozinha "de cabeça". O garçom anota o pedido numa **comanda**: o que é, para qual mesa, as observações ("sem cebola"). A comanda vai para a cozinha, alguém pega, prepara, e quando o prato sai, a comanda é riscada.

No GitHub, a comanda é a **Issue**: um pedido, um problema ou uma ideia, anotado com número, descrição e conversa, **antes** de alguém começar a mexer no código.

## 📖 O que é

Uma Issue tem:

- **Título**: o problema em uma frase.
- **Descrição**: onde acontece, o que era esperado, prints.
- **Número**: `#8`, por exemplo. Issues e PRs dividem a mesma numeração.
- **Comentários**: a conversa sobre o assunto.
- **Responsável** (*assignee*) e **etiquetas** (*labels*, como `bug` ou `ideia`).
- **Estado**: aberta (falta fazer) ou fechada (resolvida ou descartada).

## Por que usar

- **Nada se perde.** "Lembra daquele bug que você falou na call?" vira uma Issue com número.
- **O dev pode opinar antes do trabalho.** Às vezes ele responde "isso já existe" ou "faz de outro jeito", e você economiza um dia.
- **Dá para ligar o problema à solução.** O PR diz qual Issue resolve, e o histórico conta a história completa.

## Uma boa Issue

| ❌ Ruim | ✅ Boa |
|---|---|
| "o site tá bugado" | "Total do carrinho ignora o cupom de desconto" |
| sem descrição | passos para repetir o problema, o que aconteceu, o que era esperado, print |
| três problemas numa Issue só | uma Issue por problema |

## Ligando a Issue ao PR

Escreva na descrição do PR uma destas palavras, seguida do número:

```
Closes #8      Fixes #8      Resolves #8
```

Quando o PR entra na **branch padrão** (aqui, a `main`), o GitHub **fecha a Issue sozinho**.

⚠️ **Pegadinha do fluxo `dev → hom → main`:** o seu PR vai para a `dev`, que não é a branch padrão. Então o `Closes #8` no seu PR **não fecha nada**. Duas saídas:

- No seu PR, escreva `Refs #8` (só cria o link). Quem fecha é o PR de promoção `hom → main`, que leva o `Closes #8`.
- Ou feche a Issue manualmente depois do merge, com um comentário dizendo onde foi resolvida.

## 🛠️ Na prática

Pelo site: aba **Issues** → **New issue** → escolha um modelo → preencha → **Submit new issue**.

Pelo terminal:

```bash
gh issue create              # abre uma Issue (pergunta título e descrição)
gh issue list                # lista as Issues abertas
gh issue view 8              # mostra a Issue #8
```

**Pedindo para a IA:**

> "Transforme esta anotação numa Issue bem escrita, com título claro, passos para repetir e o que era esperado. Me mostre o texto antes de criar."

> "Leia a Issue #8 e me explique o que precisa ser feito. Crie uma branch `fix/...` a partir da `dev` e resolva **só** isso. No PR, escreva `Refs #8`."

## 👀 Veja neste repositório

- A [Issue #8](https://github.com/viniciagoes/vibecoding_with_git/issues/8) registrou um erro deste próprio guia: o texto dizia que a Action "bloqueava" PRs, mas não bloqueava.
- O [PR #9](https://github.com/viniciagoes/vibecoding_with_git/pull/9) corrigiu o texto e foi para a `dev` com `Refs #8`. A Issue só fechou quando a correção chegou à `main`, pelo PR de promoção com `Closes #8`.
- Os modelos de Issue ficam em [.github/ISSUE_TEMPLATE](../.github/ISSUE_TEMPLATE/problema.md). Clique em **New issue** na [aba Issues](https://github.com/viniciagoes/vibecoding_with_git/issues) para ver as opções "Problema" e "Ideia".

## ⚠️ Cuidado

- **A IA às vezes diz "resolvido" e fecha a Issue sem ter resolvido.** Quem fecha (ou confere o fechamento) é uma pessoa.
- Uma Issue por problema. Issue com cinco assuntos nunca fecha.
- Issues de repositório público são públicas. Nunca cole senhas, dados de clientes ou prints com informações pessoais.

---

Anterior: [10. Cola](10-cola.md) · Próximo: [12. Proteção de branches](12-protecao-de-branches.md)
