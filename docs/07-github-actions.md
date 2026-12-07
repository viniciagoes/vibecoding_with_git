# 7. GitHub Actions: o fiscal automático

## 🧠 A analogia

Toda cozinha séria tem um checklist: temperatura da geladeira, validade dos ingredientes, mãos lavadas. Agora imagine um **fiscal robô** que confere esse checklist sozinho, toda vez que alguém traz uma receita nova. Sem esquecer, sem preguiça, às 3 da manhã.

Isso é o **GitHub Actions**: robôs que fazem tarefas automaticamente quando algo acontece no repositório (um push, um PR aberto, um horário marcado).

## 📖 Para que serve

- **Testes**: roda os testes do projeto em todo PR. Ficou ❌? Algo quebrou.
- **Qualidade**: confere formatação e erros comuns.
- **Regras do time**: por exemplo, avisar quando um PR pula etapas.
- **Deploy**: quando algo entra na `main`, publica o site sozinho.
- **Rotinas**: backups, relatórios, lembretes.

## Como ler o resultado

- **No PR**, perto do botão de merge: ✅ *All checks have passed* ou ❌ *Some checks were not successful*.
- **Na aba Actions** do repositório: o histórico de cada execução. Clique numa execução com ❌ para ver em qual passo falhou e a mensagem de erro.

> **Regra simples: PR com ❌ não está pronto para merge.** Abra o erro, copie a mensagem e peça ajuda para a IA ou para o dev.

## ⚠️ Aviso não é trava

O fiscal robô pode pendurar uma placa vermelha na porta: "este prato não passou na conferência". Mas, se ninguém **trancar a porta**, um cozinheiro apressado ainda consegue levar o prato para o salão.

Sozinha, uma Action é só a placa. O botão de merge continua funcionando mesmo com ❌. Para virar uma porta trancada, o repositório precisa de uma **regra de proteção de branch** dizendo "só aceite o merge se estas verificações estiverem ✅".

Neste repositório isso aconteceu de verdade: o [PR #2](https://github.com/viniciagoes/vibecoding_with_git/pull/2) ficou ❌ e foi mergeado mesmo assim. Depois ligamos a trava, e o mesmo atalho foi barrado no [PR #11](https://github.com/viniciagoes/vibecoding_with_git/pull/11). Veja o [capítulo 12](12-protecao-de-branches.md).

## Como é uma Action por dentro

É um arquivo `.yml` na pasta `.github/workflows/`. Este é o de verdade deste repositório, sem os comentários:

```yaml
name: Verificar documentação         # nome que aparece no GitHub
on:                                  # QUANDO rodar
  pull_request:
  push:
    branches: [dev, hom, main]
jobs:
  links:
    runs-on: ubuntu-latest           # ONDE rodar: um computador emprestado do GitHub
    steps:                           # O QUE fazer, em ordem
      - uses: actions/checkout@v5              # baixa o código
      - run: bash scripts/verificar-links.sh   # roda a nossa verificação
```

Você não precisa saber escrever isso. Precisa saber **ler** o suficiente para entender quando, onde e o quê.

## 👀 Veja neste repositório

Este repo tem dois fiscais:

1. [verificar-docs.yml](../.github/workflows/verificar-docs.yml): confere se todo link entre os arquivos `.md` funciona, usando o script [verificar-links.sh](../scripts/verificar-links.sh).
2. [conferir-caminho-do-pr.yml](../.github/workflows/conferir-caminho-do-pr.yml): garante o caminho `dev → hom → main` (capítulo 4).

Abra a [aba Actions](https://github.com/viniciagoes/vibecoding_with_git/actions) para ver cada execução.

**Um fiscal em ação:** o [PR #2](https://github.com/viniciagoes/vibecoding_with_git/pull/2) tentou levar a `dev` direto para a `main`. Role até o fim dele e veja o ❌ em *Conferir caminho do PR*. Clique em *Details* e leia a mensagem: ela explica o erro e o que fazer. É assim que se lê uma Action que falhou. E repare: mesmo com o ❌, esse PR foi mergeado. Aviso não é trava.

**Experimente:** crie uma branch, quebre um link de propósito em algum `.md`, abra um PR para a `dev` e veja o fiscal reclamar ❌. Depois conserte e veja ficar ✅.

## ⚠️ Cuidado

- **Não peça para a IA "fazer o check passar" sem ver como ela fez.** Às vezes ela apaga o teste ou desliga a verificação. O check fica verde e o problema continua lá.
- Actions podem ter acesso a senhas de deploy. **Mudanças em `.github/workflows/` sempre passam pelo dev.**
- Em repositórios privados, Actions consomem minutos de uma cota mensal.

---

Anterior: [6. Merge e conflitos](06-merge-e-conflitos.md) · Próximo: [8. Regras de ouro](08-regras-de-ouro.md)
