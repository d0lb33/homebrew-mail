cask "exchange-mail-beta" do
  version "1.0.0,6"
  sha256 "ffe99a6b0ecea0def8e02a26fbdb056a849c2fd435ae699df39ba5338517b058"

  url "https://github.com/d0lb33/exchange-mail-mcp/releases/download/v#{version.csv.join("b")}/ExchangeMail-#{version.csv.join("b")}-arm64.zip"
  name "Exchange Mail Beta"
  desc "Menu bar app for Outlook mail, background sync and MCP approvals"
  homepage "https://github.com/d0lb33/exchange-mail-mcp/"

  livecheck do
    url "https://github.com/d0lb33/exchange-mail-mcp/releases/download/desktop-beta/manifest.json"
    strategy :json do |json|
      next if json.dig("payload", "channel") != "macos-arm64-1.0-beta"

      match = json.dig("payload", "version")&.match(/\A(1\.0\.0)b([1-9]\d{0,5})\z/)
      next unless match

      "#{match[1]},#{match[2]}"
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Exchange Mail Beta.app"

  caveats <<~EOS
    Open Exchange Mail Beta and enable automatic beta updates during setup
    or in General & updates. Updates run when the app is open and idle.
    Existing CLI users can choose Upgrade from Homebrew during setup.
    Existing CLI profiles, permissions and sync settings are shared.
  EOS
end
