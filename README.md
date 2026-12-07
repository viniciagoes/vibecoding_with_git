# Git para Vibe Coders 🍳

Um guia curto e sem jargão para quem cria software com IA (o famoso *vibe coding*) e quer trabalhar junto com um desenvolvedor de verdade **sem bagunçar o projeto**.

> **Este repositório é, ele mesmo, um exemplo.** Tudo o que o guia explica está acontecendo aqui: os commits, as branches, o Pull Request, as Actions. Sempre que aparecer 👀, é um convite para clicar e ver com seus próprios olhos.

## A analogia que usamos em todo o guia

Pense no projeto como a cozinha de um restaurante:

| Na cozinha | No Git / GitHub |
|---|---|
| O livro de receitas, com a história de cada mudança | o **repositório** |
| Separar na bancada só o que vai entrar na receita | o **staging** (`git add`) |
| Anotar no livro uma receita que funcionou | o **commit** |
| Uma bancada separada para testar sem atrapalhar o salão | a **branch** |
| Cozinha de testes → degustação → salão | **`dev` → `hom` → `main`** |
| Levar uma colher para o chef provar antes de ir ao cardápio | o **Pull Request** |
| A receita aprovada entrar no livro oficial | o **merge** |
| Um fiscal robô que confere o checklist sozinho | as **GitHub Actions** |
| O chef, que garante que nada cru chegue ao cliente | o **desenvolvedor** |
| Um ajudante rapidíssimo, mas que às vezes se distrai | a **IA** |

## Trilha de leitura

Cada capítulo leva uns 5 minutos.

1. [Por que Git existe](docs/01-por-que-git.md): repositório, local x GitHub
2. [Staging e commits](docs/02-staging-e-commits.md): salvando o jogo
3. [Branches](docs/03-branches.md): uma bancada só sua
4. [dev, hom e main](docs/04-dev-hom-main.md): o caminho até a produção
5. [Pull Requests](docs/05-pull-requests.md): pedindo para o chef provar
6. [Merge e conflitos](docs/06-merge-e-conflitos.md): juntando o trabalho
7. [GitHub Actions](docs/07-github-actions.md): o fiscal automático
8. [Regras de ouro](docs/08-regras-de-ouro.md): trabalhar com um dev sem atrapalhar
9. [Usando IA com Git](docs/09-ia-e-git.md): onde o olho humano faz diferença
10. [Cola](docs/10-cola.md): comandos e frases prontas para pedir à IA

### Indo além

11. [Issues](docs/11-issues.md): a comanda do pedido
12. [Proteção de branches](docs/12-protecao-de-branches.md): a porta trancada
13. [Desfazendo com segurança](docs/13-desfazendo-com-seguranca.md): a errata
14. [Tags e releases](docs/14-tags-e-releases.md): as edições do cardápio

E o [glossário](docs/glossario.md), para quando o dev falar uma palavra estranha.

## 👀 Explore este repositório

| Para ver... | Abra |
|---|---|
| Commits pequenos com boas mensagens | [Commits da `dev`](https://github.com/viniciagoes/vibecoding_with_git/commits/dev) |
| As branches fixas e as de tarefa | [Branches](https://github.com/viniciagoes/vibecoding_with_git/branches) |
| Um PR de verdade: descrição, revisão, checks | [Pull requests](https://github.com/viniciagoes/vibecoding_with_git/pulls?q=is%3Apr): procure **"docs: guia inicial de Git para vibe coders"** |
| Um problema anotado e resolvido por PR | [Issue #8](https://github.com/viniciagoes/vibecoding_with_git/issues/8) e [PR #9](https://github.com/viniciagoes/vibecoding_with_git/pull/9) |
| O mesmo atalho com e sem trava | [PR #2](https://github.com/viniciagoes/vibecoding_with_git/pull/2) (mergeado com ❌) e [PR #11](https://github.com/viniciagoes/vibecoding_with_git/pull/11) (bloqueado) |
| Um erro desfeito sem apagar o histórico | [PR #13](https://github.com/viniciagoes/vibecoding_with_git/pull/13) (o erro) e [PR #14](https://github.com/viniciagoes/vibecoding_with_git/pull/14) (o revert) |
| Dois PRs em conflito e a resolução | [PR #16](https://github.com/viniciagoes/vibecoding_with_git/pull/16) e [PR #17](https://github.com/viniciagoes/vibecoding_with_git/pull/17) |
| As versões publicadas do guia | [Releases](https://github.com/viniciagoes/vibecoding_with_git/releases) |
| Os fiscais automáticos rodando | [Actions](https://github.com/viniciagoes/vibecoding_with_git/actions) |
| As regras que a IA segue neste repo | [AGENTS.md](AGENTS.md) e [CLAUDE.md](CLAUDE.md) |
| O modelo de descrição de PR | [.github/pull_request_template.md](.github/pull_request_template.md) |
| Quem precisa aprovar cada parte | [.github/CODEOWNERS](.github/CODEOWNERS) |
| O que o Git nunca deve guardar | [.gitignore](.gitignore) |

## As 9 regras que mais importam

1. **Uma tarefa = uma branch**, sempre criada a partir da `dev` atualizada.
2. **Commite em pontos importantes**, com mensagens que explicam o que mudou.
3. **Nunca commite segredos** (senhas, chaves, `.env`).
4. **Toda mudança entra por Pull Request.** Nada de push direto em `dev`, `hom` ou `main`.
5. **Espere a aprovação do dev para fazer merge**, mesmo que o botão deixe.
6. **Check vermelho ❌ = não está pronto.**
7. **Confira o que a IA fez** antes de cada commit: branch certa, arquivos certos, nada estranho.
8. **Proteja `main`, `hom` e `dev`** para que ninguém, nem a IA, consiga pular o PR ([capítulo 12](docs/12-protecao-de-branches.md)).
9. **Errou depois do push? Use revert**, nunca `reset --hard` ou `--force` ([capítulo 13](docs/13-desfazendo-com-seguranca.md)).

Detalhes e outras regras no [capítulo 8](docs/08-regras-de-ouro.md).

## 🏋️ Pratique

1. **Seu primeiro PR:** faça um fork, crie uma branch a partir da `dev`, adicione seu nome no fim deste README, commit, push e abra um PR para a `dev`. Siga o [CONTRIBUTING.md](CONTRIBUTING.md).
2. **Veja o fiscal reclamar:** numa branch, quebre um link de propósito em algum `.md` e abra um PR. A Action vai ficar ❌.
3. **Tente pular etapas:** abra um PR da sua branch direto para a `main`. A Action de caminho vai ficar ❌ para avisar que o caminho está errado.
4. **Ensine sua IA:** copie o [AGENTS.md](AGENTS.md) para o seu projeto e mostre para o dev do seu time.
