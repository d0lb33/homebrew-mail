cask "exchange-mail-app" do
  version "1.1.1"
  sha256 "ddb49e7a1b4a721a7c8047de02c52b428679e935d0d68ce7e5e95c5e45479cec"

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
