cask "diskly" do
  version "2.5.0"
  sha256 "7b13eb0dd3a87304e7aadc4569fbce840162f42e897ec7288fea9e6755c2c0a7"

  url "https://github.com/mahui/diskly-dist/releases/download/v#{version}/Diskly-#{version}.dmg"
  name "Diskly"
  desc "Visual disk analyzer and cleanup tool"
  homepage "https://diskly.app.mahui.me/"

  # 内置自动更新；livecheck 指向官网 appcast，让 brew 不把内置自更新误判为版本不符。
  livecheck do
    url "https://diskly.app.mahui.me/appcast.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Diskly.app"

  # 卸载时清理 app 自己写的数据；不动其它。
  zap trash: [
    "~/Library/Application Support/Diskly",
    "~/Library/Caches/me.mahui.app.diskly",
    "~/Library/Preferences/me.mahui.app.diskly.plist",
    "~/Library/Saved Application State/me.mahui.app.diskly.savedState",
  ]
end
