# Homebrew tap for Exchange Mail

Install [Exchange Mail MCP](https://github.com/d0lb33/exchange-mail-mcp)
on an Apple Silicon Mac running macOS Sonoma or newer. Quit the apps you
want to connect, review the [formula](Formula/exchange-mail.rb), then run

```sh
brew tap d0lb33/mail
brew trust --formula d0lb33/mail/exchange-mail
brew install d0lb33/mail/exchange-mail
exchange-mail setup
```

Skip the trust command on versions of Homebrew that do not support it.
Complete Microsoft sign-in from Terminal before opening an agent.
Then choose your apps and permissions. You can name your mailbox during
setup. Reopen Claude Desktop, Claude Code or Codex and ask it to list
your Outlook accounts.

If you already signed in, use `exchange-mail setup --agents-only` to
register more apps without repeating sign-in.

## Updates

```sh
brew update && brew upgrade d0lb33/mail/exchange-mail
```

Restart the connected apps after upgrading. Use `exchange-mail --version`
to verify the installed version.
