cask "exchange-mail-app" do
  version "1.0.1"
  sha256 "30d29da3b9f1d4f1e2398f16ae960cf2bde3556f47cab3180ffd5f4a5cbae8a4"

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
