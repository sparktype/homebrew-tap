# sparktype/homebrew-tap

Homebrew formulae by sparktype.

```sh
brew install sparktype/tap/sagebox
brew install sparktype/tap/decide
brew install sparktype/tap/vox
```

| Formula | Description |
|---------|-------------|
| [sagebox](https://github.com/sparktype/sagebox) | Private secret vault for AI agents |
| [decide](https://github.com/sparktype/decide) | Choice, score, and noul decisions via TypeSafe Jev or a local model |
| [vox](https://github.com/sparktype/vox) | Local speech for Claude Code, Codex, Grok, and Gemini CLI on Apple Silicon Macs running macOS 14 or later |

## Vox

For a new installation, run `vox init` to download the voice models and then `vox install` to register the hooks and MCP tools. Restart your coding agent after installation.

To upgrade Vox, run `brew upgrade sparktype/tap/vox` and then `vox install` to refresh the hooks and skills.

If you previously installed debrief, follow the [migration guide](https://github.com/sparktype/vox/blob/main/README.md#기존-설치에서-vox로-옮기기) before switching. Keep the old executable until you have unregistered its hooks.
