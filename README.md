# My Claude Skills

Coleção pessoal de **Custom Skills** para o [Claude Code](https://docs.anthropic.com/en/docs/claude-code), a CLI oficial da Anthropic.

Skills são prompts reutilizáveis que estendem as capacidades do Claude Code, permitindo automatizar fluxos de trabalho e padronizar processos diretamente no terminal.

## Skills disponíveis

| Skill | Descrição | Comando |
|-------|-----------|---------|
| [post-mortem](./post-mortem/SKILL.md) | Guia interativo para criar Post-Mortems de incidentes, coletando informações uma pergunta por vez | `/post-mortem [nome-do-incidente]` |

## Como usar

### 1. Clone o repositório

```bash
git clone git@github.com:andreluizweb/my-claude-skills.git
```

### 2. Copie a skill desejada para o seu projeto

Copie a pasta da skill para `.claude/skills/` dentro do seu repositório:

```bash
cp -r my-claude-skills/post-mortem /caminho/do/seu-projeto/.claude/skills/
```

### 3. Use no Claude Code

Dentro do projeto, invoque a skill pelo nome:

```
/post-mortem incidente-api-fora
```

## Estrutura de uma Skill

Cada skill é uma pasta contendo um arquivo `SKILL.md` com frontmatter YAML e o prompt:

```
nome-da-skill/
└── SKILL.md
```

```yaml
---
name: nome-da-skill
description: Descrição curta da skill
disable-model-invocation: true  # opcional
argument-hint: [argumentos]     # opcional
---

# Conteúdo do prompt aqui
```

## Contribuindo

Sinta-se livre para abrir issues ou PRs com sugestões de novas skills ou melhorias nas existentes.

## Licença

MIT
