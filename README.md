# Homebrew tap for Exchange Mail

Install [Exchange Mail MCP](https://github.com/d0lb33/exchange-mail-mcp)
on an Apple Silicon Mac running macOS Sonoma or newer. Quit the apps you
want to connect, review the [formula](Formula/exchange-mail.rb), then run

```sh
brew install d0lb33/mail/exchange-mail
exchange-mail setup
```

Homebrew may ask you to trust this formula during installation.
Complete Microsoft sign-in from Terminal before opening an agent.
Then choose your apps and permissions. You can name your mailbox during
setup. Reopen Claude Desktop, Claude Code or Codex and ask it to list
your Outlook accounts.

If you already signed in, use `exchange-mail setup --agents-only` to
register more apps without repeating sign-in.

Run `exchange-mail permissions` or ask “Help me change permissions for
my Work mailbox.” You can also use `exchange-mail permissions Work` with a
label, alias or address. The `manage_permissions` MCP tool opens the same
local review. Select a mailbox, check its address, choose access and
downloads, then approve the summary in Terminal. Enter at the final
prompt cancels. The agent cannot supply permissions or approve them via MCP.

Changes apply to that mailbox across all connected multi-account apps
on the next request. No restart or new sign-in is needed. Ask the agent
to list accounts to verify. Each send still requires separate confirmation.

## Optional Mac menu bar beta

The signed, notarized app is available separately for Apple silicon and macOS 14 or later.

```sh
brew install --cask d0lb33/mail/exchange-mail-beta
open -a "Exchange Mail Beta"
```

Review the [cask](Casks/exchange-mail-beta.rb) if Homebrew prompts for trust.
Already using the CLI? Keep it installed. Quit the AI apps you want to move,
review **Upgrade from Homebrew** and choose **Upgrade selected**. Reopen
those apps once. The existing `outlook` connection keeps its name and
permissions. Background sync keeps its folders and history. [Migration guide](https://github.com/d0lb33/exchange-mail-mcp/blob/desktop-beta-1.0/native/README.md#upgrade-from-homebrew)

Enable automatic beta updates during setup or in **General & updates**.
The running app checks daily when idle. If you prefer a manual cask
upgrade, quit the app first and run the following command.

```sh
brew update && brew upgrade --cask --greedy-auto-updates d0lb33/mail/exchange-mail-beta
```

If you installed the disk image directly, use its in-app updater.
The stable formula below stays on its own release channel.

## Background sync

Use `exchange-mail sync-settings` or ask your agent to manage sync for a
mailbox. Choose on demand, background Inbox or additional folders. Review
the history range and optional encrypted attachment caching in Terminal.
Each enabled mailbox has one shared macOS login job. Ask your agent to
check sync status or refresh the Inbox now. Before uninstalling, choose
on demand for each enabled mailbox to remove the login jobs.

## Stable CLI updates

```sh
brew update && brew upgrade d0lb33/mail/exchange-mail
```

The shared MCP service and running automatic sync jobs reload compatible
upgrades automatically. Use `exchange-mail doctor` to check both versions.
Stopped jobs and on-demand profiles stay idle.

On the first upgrade from 0.6.0 or 0.6.1 the updated MCP service reloads
older running sync jobs at startup. If MCP was off, open your MCP client or
run `exchange-mail daemon restart` once for an existing automatic job.
For named mailboxes use `exchange-mail --account NAME daemon restart`.
Reconnect clients once if upgrading from before 0.6.
