# Homebrew tap for Exchange Mail

Install [Exchange Mail MCP](https://github.com/d0lb33/exchange-mail-mcp)
on an Apple Silicon Mac running macOS Sonoma or newer. Quit the apps you
want to connect, review the [formula](Formula/exchange-mail.rb), then run

```sh
brew tap d0lb33/mail
brew trust --formula d0lb33/mail/exchange-mail
brew install d0lb33/mail/exchange-mail
exchange-mail setup --agents-only
```

Skip the trust command on versions of Homebrew that do not support it.
Reopen Claude Desktop, Claude Code or Codex and ask it to add your work
account. Complete sign-in and approve access in Terminal.

## Updates

```sh
brew update && brew upgrade d0lb33/mail/exchange-mail
```

Restart the connected apps after upgrading. Use `exchange-mail --version`
to verify the installed version.
