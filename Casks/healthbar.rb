cask "healthbar" do
  version "0.10.0"
  sha256 "7632dfa6aa1097422cd90df0ba0f56077f5a69377b166e27892aaa1d208e85f6"

  url "https://github.com/gethealthbar/HealthBar-app/releases/download/v#{version}/HealthBar-#{version}.dmg"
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
