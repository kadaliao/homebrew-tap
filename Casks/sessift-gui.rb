cask "sessift-gui" do
  version "0.7.0"
  sha256 "ee79d4baaa386c15fe455b19e3276a8c3ccbf5c5a2c6a29f225b5ce6e8443b44"

  url "https://github.com/kadaliao/sessift/releases/download/v#{version}/Sessift-#{version}.dmg"
  name "Sessift"
  desc "桌面窗口：浏览多台机器上的 AI 编程助手会话，工具调用折叠，图片直接显示"
  homepage "https://github.com/kadaliao/sessift"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  # 和命令行共用配置和索引，版本要一致；远端机器上的服务也要靠命令行安装。
  depends_on formula: "kadaliao/tap/sessift"
  depends_on :macos

  app "Sessift.app"

  uninstall quit: "com.kadaliao.sessift"

  # 只删窗口自己的状态。~/.sessift 是和命令行共用的配置和索引，留着。
  zap trash: [
    "~/Library/Application Support/sessift",
    "~/Library/Saved Application State/com.kadaliao.sessift.savedState",
  ]
end
