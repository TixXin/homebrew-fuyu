cask "fuyu" do
  version "0.4.3"
  sha256 "9ea0fa3d92a2adf77cb68727976555cf1f6773674386ca12d95d43ba2ecc34b9"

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
