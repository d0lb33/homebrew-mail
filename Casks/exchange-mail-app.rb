cask "exchange-mail-app" do
  version "1.0.0"
  sha256 "3dee244fe4e8844800c6f3cd29a6619c5850452b3e64966f46e6c2db2bd66cde"

  url "https://github.com/d0lb33/exchange-mail-mcp/releases/download/v#{version}/ExchangeMail-#{version}-arm64.zip"
  name "Exchange Mail"
  desc "Menu bar app for Outlook mail, background sync and MCP approvals"
  homepage "https://github.com/d0lb33/exchange-mail-mcp/"

  livecheck do
    url "https://github.com/d0lb33/exchange-mail-mcp/releases/latest/download/manifest.json"
    strategy :json do |json|
      next if json.dig("payload", "channel") != "macos-arm64-stable"

      json.dig("payload", "version")
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Exchange Mail.app"

  caveats <<~EOS
    Open Exchange Mail from Applications to finish setup.
    Existing CLI users can keep their accounts and review Upgrade from Homebrew.
    General & updates defaults to Stable. Choose Beta there to try previews.
  EOS
end
