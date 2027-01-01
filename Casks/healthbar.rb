cask "healthbar" do
  version "0.9.0"
  sha256 "e75f8f6e8930ebf19c82cb3903c009727a45ff611b1dd56c5bcf85c7a00b1142"

  url "https://github.com/uditalias/HealthBar-app/releases/download/v#{version}/HealthBar-#{version}.dmg"
  name "HealthBar"
  desc "System monitor with a HUD shown while a shortcut is held"
  homepage "https://gethealthbar.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "HealthBar.app"

  uninstall quit: "com.uditalias.HealthBar"

  zap trash: "~/Library/Preferences/com.uditalias.HealthBar.plist"
end
