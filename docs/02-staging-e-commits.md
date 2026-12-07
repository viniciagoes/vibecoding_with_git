# 2. Staging e commits: salvando o jogo

## 🧠 A analogia

**Commit é o "salvar o jogo".** Se você morrer na próxima fase, volta para o último save.

**Staging é escolher o que vai nesse save.** Na cozinha: antes de anotar a receita no livro, você separa na bancada só os ingredientes que fazem parte dela, e deixa de fora a xícara de café que estava ali por acaso.

## Os três lugares de uma mudança

```
 Pasta de trabalho    ──git add──▶    Staging    ──git commit──▶   Histórico
 "estou mexendo"               "vai no próximo save"         "salvo, com etiqueta"
```

## 📖 O que faz um bom commit

1. **Pequeno e com um assunto só.** "Adiciona botão de login", e não "login + cores + conserta o carrinho".
2. **Funcionando.** Não salve no meio do pulo.
3. **Com uma mensagem que explica.** Quem ler daqui a 6 meses precisa entender sem abrir o código.

| ❌ Ruim | ✅ Bom |
|---|---|
| `update` | `feat: adiciona botão de login com Google` |
| `fix` | `fix: corrige total do carrinho que ignorava o desconto` |
| `mudanças` | `docs: explica como rodar o projeto no computador` |
| `asdasd` | `style: ajusta espaçamento do rodapé no celular` |

Os prefixos vêm de um padrão chamado **Conventional Commits**:

| Prefixo | Quando usar |
|---|---|
| `feat:` | algo novo para quem usa |
| `fix:` | correção de problema |
| `docs:` | documentação |
| `style:` | visual, formatação |
| `refactor:` | reorganizar código sem mudar o que ele faz |
| `test:` | testes |
| `chore:` | manutenção, configuração |
| `ci:` | automações (como as Actions) |

## Quando commitar

- ✅ Terminou uma parte que funciona.
- ✅ **Antes de pedir uma mudança grande para a IA.** É o seu save point para desfazer se der errado.
- ✅ Antes de parar o dia (e faça push também).
- ❌ Nunca: arquivos com senhas, `.env`, pastas geradas como `node_modules` ou `dist`.

## 🛠️ Na prática

```bash
git status                  # o que mudou? (use MUITO)
git diff                    # mostra linha por linha o que mudou
git add src/login.js        # coloca um arquivo no staging
git commit -m "feat: adiciona botão de login"
git log --oneline           # ver o histórico
```

**Pedindo para a IA:**

> "Rode `git status` e `git diff` e me explique o que mudou. Depois faça um commit **só** com os arquivos do botão de login, com mensagem no padrão Conventional Commits."

## 👀 Veja neste repositório

Abra a [lista de commits da `dev`](https://github.com/viniciagoes/vibecoding_with_git/commits/dev). Cada commit deste guia tem um assunto só e uma mensagem com prefixo. Clique em um para ver exatamente quais linhas mudaram (verde = adicionado, vermelho = removido).

## ⚠️ Cuidado

- `git add .` com pressa é como varrer a cozinha inteira para dentro da panela. Rode `git status` antes e confira a lista.
- Commit fica só no seu computador. Só vai para o GitHub com `git push`.

---

Anterior: [1. Por que Git](01-por-que-git.md) · Próximo: [3. Branches](03-branches.md)
