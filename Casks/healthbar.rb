cask "healthbar" do
  version "0.5.0"
  sha256 "a9b838bf35ab9bcddf7348058d991aa7d137519ddaeb1dcf6260aa76d00f19ac"

  url "https://github.com/uditalias/HealthBar-app/releases/download/v#{version}/HealthBar-#{version}.dmg",
      verified: "github.com/uditalias/HealthBar-app/"
  name "HealthBar"
  desc "System monitor with a HUD shown while a shortcut is held"
  homepage "https://uditalias.github.io/HealthBar-app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "HealthBar.app"

  uninstall quit: "com.uditalias.HealthBar"

  zap trash: "~/Library/Preferences/com.uditalias.HealthBar.plist"
end
