# 3. Branches: uma bancada só sua

## 🧠 A analogia

Você quer testar uma nova versão do molho, mas o restaurante está funcionando. Você não mexe na panela que está sendo servida: pega **uma bancada separada**, copia a receita e testa ali. Ficou bom? Leva para o chef provar. Ficou ruim? Joga fora, e ninguém foi afetado.

Essa bancada é uma **branch** (em inglês, "galho"). O projeto principal continua intacto enquanto você experimenta.

## 📖 O que é

Uma linha paralela do histórico. Você cria a partir de outra branch (normalmente a `dev`), faz seus commits nela e, quando termina, pede para juntar de volta (é o Pull Request, no capítulo 5).

```
dev          ──●──────●──────────────●──
                \                   /
feature/login    ●────●────●───────        ← sua bancada
```

## Como dar nome

Curto, minúsculo, com hífen, dizendo o que é: `tipo/o-que-faz`.

- ✅ `feature/login-google`, `fix/total-carrinho`, `docs/guia-inicial`
- ❌ `teste`, `nova-branch`, `joao2`, `ai-fix-x7k2` (daqui a uma semana ninguém sabe o que é)

## Uma tarefa = uma branch

- Uma branch **por tarefa**. Não por dia, nem por mensagem que você manda para a IA.
- Terminou → PR → merge → **apaga a branch**.
- Branch que vive semanas fica cada vez mais diferente da `dev`, e isso vira conflito.

## Faxina: apague a bancada depois de usar

Branch mergeada que fica parada é como bancada suja: ninguém sabe se ainda tem algo importante ali. Depois do merge, apague:

- **No GitHub**: o PR mostra um botão **Delete branch** logo após o merge. Melhor ainda: em **Settings → General**, marque *Automatically delete head branches*, e o GitHub apaga sozinho.
- **No seu computador**: `git branch -d nome-da-branch`. O `-d` minúsculo só apaga se a branch já foi mergeada. É o jeito seguro.
- Para sumir com as cópias de branches que já não existem no GitHub: `git fetch --prune`.

Não se preocupe com as fixas: `dev`, `hom` e `main` estão protegidas contra exclusão ([capítulo 12](12-protecao-de-branches.md)).

## 🛠️ Na prática

```bash
git switch dev                            # vai para a dev
git pull                                  # atualiza com o que a equipe fez
git switch -c feature/login-google        # cria a nova branch e entra nela
git branch                                # lista branches (a com * é onde você está)
git push -u origin feature/login-google   # envia a branch para o GitHub
```

**Pedindo para a IA:**

> "Antes de começar, crie UMA branch a partir da `dev` atualizada, chamada `feature/login-google`. Faça todo o trabalho desta tarefa nela. Não crie outras branches sem me perguntar."

## 👀 Veja neste repositório

Abra a [aba Branches](https://github.com/viniciagoes/vibecoding_with_git/branches). Você vai ver as fixas (`main`, `hom`, `dev`) e, de vez em quando, uma branch de tarefa em andamento. Este guia foi escrito na branch `docs/guia-inicial`, que já foi apagada depois do merge. Ela continua registrada no [PR #1](https://github.com/viniciagoes/vibecoding_with_git/pull/1). Este repositório tem a faxina automática ligada.

## ⚠️ Cuidado com a IA

Ferramentas de IA costumam criar uma branch nova para cada pedido, com nomes automáticos. Em pouco tempo o repo tem 40 branches e ninguém sabe qual tem o quê. Veja [9. Usando IA com Git](09-ia-e-git.md).

---

Anterior: [2. Staging e commits](02-staging-e-commits.md) · Próximo: [4. dev, hom e main](04-dev-hom-main.md)
