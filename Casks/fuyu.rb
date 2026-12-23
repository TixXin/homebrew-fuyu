cask "fuyu" do
  version "0.4.1"
  sha256 "d8bf7ec8a92dc4893ab721b9ad40cc1f2de7b5511156329662a8a174b1610148"

  url "https://github.com/TixXin/fuyu/releases/download/v#{version}/Fuyu_#{version}_aarch64.dmg",
      verified: "github.com/TixXin/fuyu/"
  name "Fuyu"
  desc "Floating desktop island for tasks, clipboard, messages, music and AI agents"
  homepage "https://fuyu.ing/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Fuyu.app"

  uninstall quit: "com.tixxin.fuyu"

  zap trash: [
    "~/.fuyu",
    "~/Library/Application Support/com.tixxin.fuyu",
    "~/Library/Caches/com.tixxin.fuyu",
    "~/Library/Preferences/com.tixxin.fuyu.plist",
    "~/Library/Saved Application State/com.tixxin.fuyu.savedState",
    "~/Library/WebKit/com.tixxin.fuyu",
  ]
end
