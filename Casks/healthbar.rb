cask "healthbar" do
  version "0.7.0"
  sha256 "9da125bb566b25f720d8ec9c130d285c4b06d603cd9c3f0b0fba0d0ffbbe5d38"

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
