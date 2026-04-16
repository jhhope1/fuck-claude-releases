# fuck-claude-releases

Public distribution binaries for **fuck-claude** — a macOS app that lets you literally slap your laptop when Claude Code pisses you off, and it yells at Claude on your behalf.

Source lives in a private repo.

## Install

```
curl -fsSL https://github.com/jhhope1/fuck-claude-releases/raw/main/install.sh | bash
```

The script downloads the latest `.app`, drops it in `/Applications/`, and strips the quarantine flag so macOS actually lets you open it (the app is ad-hoc signed, not Apple-notarized).

## Requirements

- macOS 12+
- Node v20+  (`node --version`)
- Claude Code CLI, logged in:
  ```
  npm install -g @anthropic-ai/claude-code
  claude
  ```

The app uses your existing Claude login to generate context-aware insults — no API key required, but you do need to be logged in via the CLI.

## Launch

```
open /Applications/fuck-claude.app
```

Slap the laptop. The mic picks it up, the app reads your recent Claude Code conversation, and a voice yells a situation-specific insult at you. Claude then whimpers an apology.
