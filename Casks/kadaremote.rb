cask "kadaremote" do
  version "0.4.1"
  sha256 "6f44f15b2975e98ffd72c2681102fb9bed56ef9567763af714cd97a746c0e44d"

  url "https://github.com/kadaliao/kadaremote/releases/download/v#{version}/KadaRemote-#{version}.dmg"
  name "KadaRemote"
  desc "原生的远程桌面：用手机、平板或另一台电脑控制这台，走 Tailscale 或局域网"
  homepage "https://github.com/kadaliao/kadaremote"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "KadaRemote.app"

  uninstall quit: "com.kadaliao.kadaremote.mac"

  # 这台 Mac 的身份密钥和已配对的设备都在 Application Support 里，删了要重新配对。
  zap trash: [
    "~/Library/Application Support/KadaRemote",
    "~/Library/Caches/com.kadaliao.kadaremote.mac",
    "~/Library/HTTPStorages/com.kadaliao.kadaremote.mac",
    "~/Library/Preferences/com.kadaliao.kadaremote.mac.plist",
    "~/Library/Saved Application State/com.kadaliao.kadaremote.mac.savedState",
  ]
end
