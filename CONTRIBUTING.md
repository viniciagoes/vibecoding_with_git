# Como contribuir com este guia

Contribuir aqui é também a melhor forma de praticar. O caminho é o mesmo que o guia ensina:

1. **Crie sua cópia.** Se você não é colaborador deste repositório, faça um **Fork** (botão no canto superior direito do GitHub). Depois, clone para o seu computador.
2. **Parta da `dev` atualizada** e crie uma branch para a sua tarefa:

   ```bash
   git switch dev
   git pull
   git switch -c docs/melhora-capitulo-3
   ```

3. **Faça commits pequenos** com mensagens no padrão Conventional Commits (`docs: ...`, `fix: ...`).
4. **Confira os links** antes de enviar:

   ```bash
   bash scripts/verificar-links.sh
   ```

5. **Faça push e abra um PR para a `dev`.** O [template](.github/pull_request_template.md) vai aparecer: preencha tudo, inclusive a parte sobre uso de IA.
6. **Espere a revisão.** Ajuste na mesma branch se pedirem mudanças. Quem faz o merge é quem revisou.

## Estilo do texto

- Escreva para quem nunca programou: frases curtas, sem jargão, sempre com uma analogia.
- Cada capítulo segue as seções: 🧠 analogia, 📖 o que é, 🛠️ na prática, 👀 veja neste repositório, ⚠️ cuidado.
- Mostre o conceito acontecendo aqui no repositório sempre que der.
