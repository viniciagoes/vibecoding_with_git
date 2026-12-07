# 1. Por que Git existe (e por que você deveria se importar)

## 🧠 A analogia

Imagine um livro de receitas onde cada cozinheiro rabisca por cima do outro. Ninguém sabe quem mudou o quê, e se a torta desandou, não dá para voltar para a versão que funcionava.

O Git é um **livro de receitas com memória**: guarda cada versão, quem fez cada mudança e por quê. Dá para voltar no tempo, testar ideias sem estragar o original e várias pessoas mexerem ao mesmo tempo.

## 📖 O que é, de verdade

- **Git**: programa que guarda o histórico do seu projeto. Roda no seu computador.
- **Repositório (repo)**: a pasta do projeto + todo o histórico dela.
- **GitHub**: site que guarda uma cópia do repositório na nuvem e adiciona ferramentas de equipe (Pull Requests, revisões, Actions).

Git e GitHub não são a mesma coisa. **Git é o caderno; GitHub é a biblioteca** onde a equipe deixa o caderno compartilhado.

## Local x remoto

- **Local**: a cópia no seu computador. Suas mudanças ficam só aqui até você enviar.
- **Remoto** (normalmente chamado `origin`): a cópia no GitHub. É o que a equipe vê.
- `git push` = **enviar** suas mudanças para o GitHub.
- `git pull` = **trazer** as mudanças dos outros para o seu computador.

> 💡 Se você não fez push, ninguém viu. E se o seu computador quebrar, perdeu.

## 👀 Veja neste repositório

Na [página de commits](https://github.com/viniciagoes/vibecoding_with_git/commits/dev) deste repo, cada linha é uma versão salva do projeto, com autor, data e explicação. Esse é o livro de receitas com memória.

## ⚠️ Onde o olho humano ajuda

A IA sabe rodar comandos de Git, mas não sabe sozinha **o que** é importante guardar nem **quando**. Esse julgamento é seu (e do dev). O resto deste guia é sobre isso.

---

Próximo: [2. Staging e commits](02-staging-e-commits.md)
