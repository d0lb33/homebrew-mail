cask "exchange-mail-app" do
  version "1.1.0"
  sha256 "139283cc72bc123d94299e54d87d97838ab1750dac75f797d6e2e42a1de1ce0e"

  url "https://github.com/d0lb33/Baton/releases/download/v#{version}/ExchangeMail-#{version}-arm64.zip"
  name "Baton"
  desc "Menu bar app for Outlook, Gmail, Yahoo Mail and MCP approvals"
  homepage "https://github.com/d0lb33/Baton/"

  livecheck do
    url "https://github.com/d0lb33/Baton/releases/latest/download/manifest.json"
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
    Open Baton from Applications to finish setup. The bundle remains Exchange Mail.app.
    Existing CLI users can keep their accounts and review Upgrade from Homebrew.
    General & updates defaults to Stable. Choose Beta there to try previews.
  EOS
end
