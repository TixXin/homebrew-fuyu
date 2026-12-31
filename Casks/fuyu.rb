cask "fuyu" do
  version "0.4.5"
  sha256 "c557d9853a7b83040407ce1cb2682bb6a726fc074cfd394c0ce811af064a9843"

  url "https://github.com/TixXin/fuyu/releases/download/v#{version}/Fuyu_#{version}_aarch64.dmg",
      verified: "github.com/TixXin/fuyu/"
  name "Fuyu"
  desc "Floating desktop island for tasks, clipboard, messages, music and AI agents"
  homepage "https://fuyu.tix.xin/"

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
