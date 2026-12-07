# Regras de Git para agentes de IA

> Este arquivo é lido por ferramentas de IA (Claude Code via `CLAUDE.md`, Cursor, Codex, Copilot e outras).
> **Copie para o seu projeto** e ajuste a seção "Fluxo deste projeto" junto com o desenvolvedor.

## Fluxo deste projeto

- Branches fixas: `main` (produção), `hom` (homologação), `dev` (desenvolvimento).
- Toda tarefa começa da `dev` atualizada e termina num Pull Request para a `dev`.
- Quem faz merge é o desenvolvedor responsável. **A IA nunca faz merge.**

## Branches

- Antes de começar, diga em qual branch estamos e rode `git status`.
- Use UMA branch por tarefa, com nome `tipo/descricao-curta` (ex.: `feature/login-google`, `fix/total-carrinho`).
- Não crie branches novas sem perguntar. Se já existe uma branch para a tarefa, continue nela.
- Nunca commite diretamente em `main`, `hom` ou `dev`.

## Commits

- Commite a cada etapa que funciona: escopo pequeno, um assunto só.
- Mensagens no padrão Conventional Commits, em português: `feat:`, `fix:`, `docs:`, `style:`, `refactor:`, `test:`, `chore:`, `ci:`.
- Antes de commitar, mostre `git status` e `git diff --stat`. Adicione arquivos pelo nome; não use `git add .` sem conferir.
- Nunca commite segredos (`.env`, chaves, senhas, tokens), arquivos gerados ou pessoais. Se encontrar um, pare e avise.

## Escopo

- Altere apenas o necessário para a tarefa. Melhorias fora do escopo: sugira, não faça.
- Não altere `.github/workflows/`, configurações de deploy ou testes existentes sem pedir permissão.
- Nunca apague, pule ou desative testes ou verificações para fazê-los passar.

## Push, PR e merge

- Pergunte antes de fazer push.
- Abra o PR para a `dev` usando `.github/pull_request_template.md`. Na descrição: o que mudou, como testar e onde há incerteza.
- Nunca faça merge nem aprove PRs.

## Comandos proibidos sem autorização explícita

`git push --force`, `git reset --hard`, `git clean`, `git checkout .`, `git restore .`, `git rebase`,
`git branch -D`, `git commit --amend` em commits já enviados, qualquer comando com `--no-verify`.

## Conflitos

- Não resolva sozinho. Mostre as duas versões, explique o que cada uma faz, recomende uma solução e espere a confirmação.
