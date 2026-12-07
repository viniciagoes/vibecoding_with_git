# 14. Tags e releases: as edições do cardápio

## 🧠 A analogia

O restaurante não troca o cardápio impresso a cada receita ajustada na cozinha. De tempos em tempos, ele lança uma **nova edição**: "Cardápio de Verão 2026". Todo mundo sabe exatamente quais pratos estavam naquela edição, e dá para comparar com a anterior.

- A **tag** é a etiqueta "Edição de Verão 2026" colada numa página do livro de receitas: marca *este* momento do histórico.
- A **release** é o lançamento: a etiqueta mais um anúncio dizendo o que mudou desde a edição anterior.

## 📖 O que é

- **Tag**: um nome fixo para um commit específico, como `v1.0.0`. Diferente de uma branch, a tag **não anda**: aponta sempre para o mesmo commit.
- **Release** (no GitHub): uma página ligada a uma tag, com título, notas do que mudou e, se for o caso, arquivos para baixar.

## Por que usar

- **Saber o que está no ar.** "Qual versão os clientes estão usando?" → `v1.1.0`.
- **Comparar.** "O que mudou da `v1.0.0` para a `v1.1.0`?" O GitHub mostra a diferença exata.
- **Voltar com segurança.** Se a versão nova der problema, o dev sabe exatamente para qual ponto voltar.
- **Comunicar.** As notas da release contam para o time (e para os clientes) o que há de novo.

## Como dar o número: `MAIOR.MENOR.CORREÇÃO`

O padrão mais usado se chama **versionamento semântico** (*SemVer*). Pense nas edições do cardápio:

| Parte | Quando aumenta | No cardápio | Exemplo |
|---|---|---|---|
| **MAIOR** | mudou algo que quebra o que existia | restaurante mudou de culinária | `1.4.2` → `2.0.0` |
| **MENOR** | coisas novas, sem quebrar as antigas | pratos novos no cardápio | `1.0.0` → `1.1.0` |
| **CORREÇÃO** | só consertos | menos sal no risoto | `1.1.0` → `1.1.1` |

Quando um número sobe, os da direita voltam para zero.

## Onde criar

**Na `main`, depois da promoção.** A tag marca o que foi para produção. Não faz sentido etiquetar uma edição do cardápio com um prato que ainda está na cozinha de testes.

## 🛠️ Na prática

Pelo site: aba **Releases** → **Draft a new release** → *Choose a tag* (digite `v1.1.0` para criar) → *Target*: `main` → escreva o título e as notas (o botão **Generate release notes** monta um rascunho com os PRs) → **Publish release**.

Pelo terminal:

```bash
gh release create v1.1.0 --target main --generate-notes   # tag + release
git tag                                                    # lista as tags
git switch --detach v1.0.0                                 # "visita" a versão antiga, só para olhar
git switch dev                                             # volta ao trabalho
```

**Pedindo para a IA:**

> "Liste os PRs que entraram na `main` desde a última release e escreva um rascunho de notas em linguagem simples. Sugira o número da versão seguindo SemVer e me explique por quê. Não crie a release, eu reviso antes."

## 👀 Veja neste repositório

Abra a [aba Releases](https://github.com/viniciagoes/vibecoding_with_git/releases):

- **`v1.0.0`**: a primeira versão do guia, com os capítulos 1 a 10.
- **`v1.1.0`**: Issues, proteção de branches, revert, um conflito de verdade e este capítulo. É uma versão **MENOR** porque só adicionou coisas, sem quebrar nada.

Para comparar as duas, abra [v1.0.0...v1.1.0](https://github.com/viniciagoes/vibecoding_with_git/compare/v1.0.0...v1.1.0).

## ⚠️ Cuidado

- **Nunca mova nem apague uma tag que já foi publicada.** Quem baixou a `v1.0.0` espera que ela seja sempre a mesma coisa. Errou? Lance a `v1.0.1`. A IA às vezes "corrige" uma tag apagando e recriando: não deixe.
- **Quem decide o número da versão é uma pessoa.** A IA pode sugerir, mas "isso quebra algo para o usuário?" é uma decisão de produto.
- **Revise as notas geradas automaticamente.** Elas listam títulos de PR, não explicam o que mudou para quem usa.

---

Anterior: [13. Desfazendo com segurança](13-desfazendo-com-seguranca.md) · Voltar para o [início](../README.md)
