cask "gears" do
  version "0.1.0"
  sha256 "fec4c20e066fdf5ca8e42b5dcd592fa0eba0d10a84becfee3833e6871ceaa361"

  url "https://github.com/kadaliao/gears/releases/download/v#{version}/Gears-#{version}.dmg"
  name "Gears"
  desc "在一个窗口里安装、更新、卸载 Kada Liao 做的应用"
  homepage "https://kadaliao.github.io/gears/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # 应用会自己提示并换上新版本，brew upgrade 默认跳过。
  auto_updates true
  depends_on macos: :sonoma

  app "Gears.app"

  uninstall quit: "com.kadaliao.gears"

  # 只有上次取到的应用目录、图标缓存和窗口位置。用 Gears 装的应用不受影响。
  zap trash: [
    "~/Library/Application Support/Gears",
    "~/Library/Caches/com.kadaliao.gears",
    "~/Library/HTTPStorages/com.kadaliao.gears",
    "~/Library/Preferences/com.kadaliao.gears.plist",
  ]
end
