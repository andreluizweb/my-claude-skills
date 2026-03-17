# Statusline — Claude Code

## O que é o Statusline do Claude Code

O Claude Code permite customizar a linha de status exibida no terminal durante uma sessão. Essa linha aparece abaixo do prompt de input e pode exibir informações contextuais sobre a sessão em andamento.

A configuração é feita via `statusLine` no `settings.json` do Claude Code. O comando configurado recebe um JSON via `stdin` com dados da sessão e deve imprimir o texto formatado da statusline via `stdout`.

### Dados disponíveis no JSON de entrada

```json
{
  "model": {
    "id": "claude-sonnet-4-6",
    "display_name": "Sonnet 4.6"
  },
  "workspace": {
    "current_dir": "/caminho/atual",
    "project_dir": "/caminho/do/projeto"
  },
  "context_window": {
    "used_percentage": 42,
    "total_input_tokens": 12345,
    "total_output_tokens": 6789,
    "context_window_size": 200000
  },
  "cost": {
    "total_cost_usd": 0.15,
    "total_duration_ms": 30000,
    "total_api_duration_ms": 12000
  }
}
```

> Nem todos os campos estão sempre presentes. O script deve tratar campos ausentes.

---

## Statusline incluída: `statusline-command.sh`

Statusline estilo **Powerline** com ícones Nerd Font. Exibe os seguintes segmentos em sequência:

| Segmento | Cor | Condição |
|---|---|---|
| `user@host` | Azul | Sempre |
| Pasta atual | Ciano | Sempre |
| Branch git | Amarelo | Se dentro de um repositório git |
| Versão do package.json | Magenta | Se encontrar `package.json` na árvore |
| Modelo Claude | Escuro | Se disponível |
| Uso do contexto (%) | Verde | Se disponível |
| Data e hora | — | Sempre |

**Preview:**

```
 andre@macbook  my-claude-skills  main  v1.2.0  claude-sonnet-4-6  ctx: 12%   17/03/2026 18:00:00
```

### Requisitos

- [`jq`](https://jqlang.github.io/jq/) instalado (`brew install jq`)
- Terminal com fonte **Nerd Font** (para os ícones e setas Powerline)
  - Recomendado: [JetBrainsMono Nerd Font](https://www.nerdfonts.com/)

---

## Instalação

### 1. Copie o script para um local acessível

```bash
cp statusline-command.sh ~/.claude/statusline-command.sh
chmod +x ~/.claude/statusline-command.sh
```

### 2. Configure o Claude Code

Abra (ou crie) o arquivo `~/.claude/settings.json` e adicione a chave `statusLine`:

```json
{
  "statusLine": {
    "type": "command",
    "command": "bash ~/.claude/statusline-command.sh"
  }
}
```

> Você também pode usar o comando `/statusline` dentro do Claude Code para configurar isso interativamente.

### 3. Reinicie uma sessão do Claude Code

A statusline será exibida automaticamente na próxima sessão.

---

## Criando sua própria statusline

A forma mais simples é usar o comando `/statusline` diretamente dentro do Claude Code. Basta descrever o que você quer exibir em linguagem natural:

```
/statusline exibe o modelo atual, o uso do contexto e a hora
```

O Claude Code vai gerar o script, salvá-lo em `~/.claude/` e configurar o `settings.json` automaticamente. Você pode ir refinando com novos comandos:

```
/statusline adiciona a branch git com cor amarela
/statusline usa estilo powerline com setas
/statusline remove o campo de custo
```

---

## Referência

- [Documentação oficial: Claude Code Statusline](https://code.claude.com/docs/en/statusline.md)
