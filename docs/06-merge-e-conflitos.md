# 6. Merge e conflitos

## 🧠 A analogia

**Merge** é quando o chef aprova e sua receita é copiada para o livro oficial. A partir daí ela faz parte do cardápio.

**Conflito** é quando dois cozinheiros mudaram **a mesma linha** da mesma receita: um escreveu "2 colheres de sal", o outro "1 colher de açúcar". O Git não adivinha quem está certo: ele para e pergunta.

## 📖 Merge

Merge junta os commits de uma branch em outra. No GitHub, é o botão verde no fim do PR. Ele tem três versões:

| Opção | O que faz |
|---|---|
| **Create a merge commit** | junta tudo e cria um commit "de junção". Guarda o histórico completo. |
| **Squash and merge** | espreme todos os commits do PR num só. Histórico mais limpo. |
| **Rebase and merge** | reaplica os commits um a um, em fila. |

Qual usar é decisão da equipe. Siga o padrão do projeto.

## 📖 Conflito

Ele aparece assim dentro do arquivo:

```
<<<<<<< HEAD
const preco = 10;
=======
const preco = 12;
>>>>>>> feature/novo-preco
```

- Entre `<<<<<<<` e `=======`: a versão da branch onde você está.
- Entre `=======` e `>>>>>>>`: a versão que está chegando.

Resolver é escolher uma das duas (ou combinar as duas) e apagar as três linhas de marcação. Depois, commit.

## Como evitar conflitos

- Branches curtas: dias, não semanas.
- Traga as novidades da `dev` para a sua branch com frequência:

  ```bash
  git fetch
  git merge origin/dev
  ```

- Combine com a equipe quem está mexendo em qual parte.

## ⚠️ Onde o olho humano é essencial

Conflito é onde a IA mais erra com confiança. Ela pode "resolver" apagando o trabalho de outra pessoa, ou juntando as duas versões num código que nem funciona.

- Se o conflito é em código que não é seu, **chame o dev**.
- Se pedir para a IA, peça para ela **explicar antes de mexer**:

> "Há um conflito em `carrinho.js`. Não resolva ainda. Me mostre as duas versões, explique o que cada uma faz e recomende uma solução. Só depois que eu confirmar, aplique e faça o commit."

## 👀 Veja neste repositório

Quando o PR deste guia foi aceito, o merge entrou no [histórico da `dev`](https://github.com/viniciagoes/vibecoding_with_git/commits/dev). Os commits da branch `docs/guia-inicial` passaram a fazer parte dela.

### Um conflito de verdade

Dois PRs foram abertos ao mesmo tempo, saindo do mesmo ponto da `dev`. Cada um adicionava uma "regra 8" no mesmo lugar do README:

- [PR #16](https://github.com/viniciagoes/vibecoding_with_git/pull/16): "8. Proteja `main`, `hom` e `dev`". Entrou primeiro, sem problema.
- [PR #17](https://github.com/viniciagoes/vibecoding_with_git/pull/17): "8. Errou depois do push? Use revert". Quando chegou a vez dele, o GitHub avisou: *This branch has conflicts that must be resolved*.

Para resolver, trouxemos a `dev` para dentro da branch do #17 (`git merge origin/dev`), e o Git mostrou:

```
<<<<<<< HEAD
8. **Errou depois do push? Use revert**, ...
=======
8. **Proteja `main`, `hom` e `dev`** ...
>>>>>>> origin/dev
```

As duas regras eram boas e não se contradiziam. Então a resolução foi **manter as duas**: proteger virou a 8, revert virou a 9, e o título mudou para "As 9 regras". Escolher só uma teria apagado o trabalho do outro PR.

No #17, veja o comentário explicando a decisão e, na aba *Commits*, o commit `merge: resolve conflito nas regras do README...`.

> 💡 Repare que não foi preciso abrir outro PR, nem usar `--force`. O conflito foi resolvido **na própria branch**, com um commit a mais.

---

Anterior: [5. Pull Requests](05-pull-requests.md) · Próximo: [7. GitHub Actions](07-github-actions.md)
