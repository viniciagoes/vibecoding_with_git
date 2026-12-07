# 5. Pull Requests: pedindo para o chef provar

## 🧠 A analogia

Você testou o molho na sua bancada e acha que ficou ótimo. Você **não** despeja ele na panela do salão. Você leva uma colher para o chef e diz: "mudei isso, por causa daquilo. Pode entrar no cardápio?"

O chef prova, comenta ("menos sal"), você ajusta, e só então ele aprova.

Isso é um **Pull Request (PR)**: um pedido formal para juntar a sua branch em outra, com espaço para revisão, comentários e verificações automáticas.

## 📖 O que tem num PR

- **De onde para onde**: por exemplo, `feature/login` → `dev`.
- **Título e descrição**: o que mudou, por quê e como testar.
- **Files changed**: cada linha alterada, para o revisor ler.
- **Conversa**: comentários do revisor, inclusive em linhas específicas do código.
- **Checks**: as Actions rodando (✅ ou ❌).
- **Botão de merge**: que **quem revisou** aperta.

## O que faz um bom PR

- **Pequeno.** Revisar 50 linhas leva 5 minutos. Revisar 3.000 linhas... ninguém revisa de verdade.
- **Bem descrito**, mesmo que pareça óbvio para você. Use o [template deste repo](../.github/pull_request_template.md).
- **Testado por você antes.** Abriu o app, clicou, funcionou.
- **Com prints ou vídeo** quando mexer em tela.
- **Honesto sobre a IA.** "Essa parte a IA fez e eu não entendi bem" ajuda (muito) o revisor a saber onde olhar.

## Antes do PR: a Issue

Muitas vezes o trabalho começa antes do código, com uma **Issue**: o pedido ou problema anotado no GitHub, como a comanda de um restaurante. Aí o PR diz qual Issue resolve. Veja o [capítulo 11](11-issues.md).

## Depois de abrir

1. **Espere.** O dev pode comentar ou pedir mudanças.
2. **Ajuste na mesma branch**, commit e push. O PR se atualiza sozinho. Não abra outro PR.
3. Responda os comentários.
4. **Quem faz o merge é quem revisou**, ou você, quando ele disser "pode fazer o merge".

## 🛠️ Na prática

**Pelo site:** depois do `git push`, o GitHub mostra um botão amarelo **"Compare & pull request"**. Escolha a base (`dev`), preencha a descrição e clique em **Create pull request**.

**Pelo terminal** (com o [GitHub CLI](https://cli.github.com/)):

```bash
gh pr create --base dev
```

**Pedindo para a IA:**

> "Faça push da branch e abra um PR para a `dev` usando o template do repositório. Na descrição, liste o que mudou, como testar e qualquer parte que o revisor deveria olhar com atenção. **Não faça merge.**"

## 👀 Veja neste repositório

Abra a [aba Pull requests](https://github.com/viniciagoes/vibecoding_with_git/pulls?q=is%3Apr) e procure o PR **"docs: guia inicial de Git para vibe coders"**. Foi assim que este guia entrou no projeto: branch `docs/guia-inicial` → PR para `dev` → revisão → merge.

Repare em:

- a **descrição**, que segue o template;
- a aba **Commits**, com vários commits pequenos em vez de um gigante;
- os **Checks**, que são as Actions conferindo o trabalho.

## ⚠️ Cuidado

- Ainda não terminou mas quer opinião? Abra como **Draft** (rascunho). É o jeito educado de dizer "ainda não é para aprovar, mas olha aí".
- Nunca faça merge do seu próprio PR só porque o botão deixou. O botão não sabe se o dev revisou; você sabe.

---

Anterior: [4. dev, hom e main](04-dev-hom-main.md) · Próximo: [6. Merge e conflitos](06-merge-e-conflitos.md)
