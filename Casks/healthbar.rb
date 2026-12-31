cask "healthbar" do
  version "0.8.0"
  sha256 "ced7caa312324e29e08c6db91f27698e7c6549f3bcb510b8f07b60171df19b4f"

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
