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

---

Anterior: [5. Pull Requests](05-pull-requests.md) · Próximo: [7. GitHub Actions](07-github-actions.md)
