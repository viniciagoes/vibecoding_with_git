# 12. Proteção de branches: a porta trancada

## 🧠 A analogia

No [capítulo 7](07-github-actions.md) vimos que a Action é o fiscal que pendura uma **placa vermelha** quando algo está errado. Só que placa não segura ninguém: um cozinheiro apressado passa por ela e leva o prato para o salão mesmo assim.

A **proteção de branch** é a **porta trancada**. Ela só abre quando o checklist está todo ✅ e o prato veio pelo caminho certo. Não importa quem esteja com pressa: você, o dev ou a IA.

## 📖 O que é

São regras que o GitHub aplica a branches importantes. As mais comuns:

| Regra | O que impede |
|---|---|
| **Exigir Pull Request** | push direto na branch; tudo tem que entrar por PR |
| **Exigir verificações** (*status checks*) | merge enquanto uma Action estiver ❌ ou rodando |
| **Exigir aprovação** | merge sem que outra pessoa aprove o PR |
| **Bloquear force push** | reescrever o histórico da branch |
| **Bloquear exclusão** | apagar a branch |

No GitHub, ficam em **Settings → Rules → Rulesets** (ou, no jeito antigo, *Settings → Branches*).

## Aviso x trava: o mesmo atalho, duas vezes

Este repositório viveu as duas situações:

| | [PR #2](https://github.com/viniciagoes/vibecoding_with_git/pull/2) | [PR #11](https://github.com/viniciagoes/vibecoding_with_git/pull/11) |
|---|---|---|
| Tentou | `dev → main`, pulando a `hom` | `dev → main`, pulando a `hom` |
| A Action | ❌ avisou | ❌ avisou |
| Proteção de branch | não existia | ligada |
| Resultado | **mergeado mesmo assim** | **Merging is blocked**: fechado sem merge |

Quando tentamos fazer o merge do #11 pelo terminal, o GitHub respondeu:

```
Pull request #11 is not mergeable: the base branch policy prohibits the merge.
```

## As regras deste repositório

| Branch | Só entra por PR | Verificações obrigatórias | Bloqueia force push e exclusão |
|---|---|---|---|
| `main` e `hom` | ✅ | *Links internos* e *Caminho dev → hom → main* | ✅ |
| `dev` | ✅ | *Links internos* | ✅ |

Não exigimos aprovação de outra pessoa porque este repositório tem um dono só, e o GitHub não deixa você aprovar o próprio PR. **Num time, ligue a aprovação obrigatória**: é ela que garante que o dev revisou.

## ⚠️ Repositório público ou plano pago

No plano gratuito do GitHub, **a proteção de branches só funciona em repositórios públicos**. Em repositório privado, o GitHub pede o plano Pro (ou Team, para organizações).

Este repositório era privado e **foi tornado público para ligar a trava**. Antes de fazer isso num projeto seu:

- **O histórico inteiro fica visível**: todos os commits, de todas as branches, desde o primeiro.
- **O e-mail de quem fez cada commit também.** Aqui descobrimos que os commits feitos pelo site do GitHub usavam o e-mail pessoal do dono. Para evitar isso, ative *Keep my email addresses private* em **Settings → Emails** da sua conta *antes* de commitar.
- **Procure segredos no histórico**, não só nos arquivos atuais. Uma senha apagada num commit antigo continua lá.

Na dúvida, pergunte ao dev. Projetos de empresa quase sempre estão numa organização com plano pago, e a proteção funciona mesmo privada.

## 🛠️ Na prática

Pelo site: **Settings → Rules → Rulesets → New ruleset → New branch ruleset**. Dê um nome, escolha as branches (*Add target*), marque as regras e salve com *Enforcement status: Active*.

**Pedindo para a IA** (com o dev de acordo, porque é uma configuração do repositório):

> "Liste as regras de proteção das branches `main`, `hom` e `dev` deste repositório e me explique em linguagem simples o que cada uma impede. Não altere nada."

## 👀 Veja neste repositório

- Compare o [PR #2](https://github.com/viniciagoes/vibecoding_with_git/pull/2) (mergeado com ❌) com o [PR #11](https://github.com/viniciagoes/vibecoding_with_git/pull/11) (bloqueado). No #11, role até o fim e veja a caixa vermelha de merge bloqueado.
- Na [aba Branches](https://github.com/viniciagoes/vibecoding_with_git/branches), `main`, `hom` e `dev` aparecem com um ícone de escudo: são as protegidas.

## ⚠️ Cuidado

- **Proteção também vale para a IA.** É a forma mais segura de garantir que ela não faça push direto na `main`, mesmo que alguém esqueça a regra no AGENTS.md.
- **Administradores podem ter permissão para "furar" a trava** (o GitHub chega a sugerir a opção `--admin`). Neste repositório ninguém está na lista de exceções. Se a IA sugerir `--admin` ou "desligar a proteção rapidinho", a resposta é não. Chame o dev.

---

Anterior: [11. Issues](11-issues.md) · Próximo: [13. Desfazendo com segurança](13-desfazendo-com-seguranca.md)
