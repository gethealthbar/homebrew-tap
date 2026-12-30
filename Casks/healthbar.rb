cask "healthbar" do
  version "0.6.1"
  sha256 "ce9903e95d6cd5f8f7f0d0218e1096a3797bfaa18e213fa545d164b14c67e8c1"

  url "https://github.com/uditalias/HealthBar-app/releases/download/v#{version}/HealthBar-#{version}.dmg"
  name "HealthBar"
  desc "System monitor with a HUD shown while a shortcut is held"
  homepage "https://gethealthbar.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "HealthBar.app"

  uninstall quit: "com.uditalias.HealthBar"

  zap trash: "~/Library/Preferences/com.uditalias.HealthBar.plist"
end
