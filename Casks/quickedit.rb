cask "quickedit" do
  version "0.7.0"
  sha256 "4f0349670083115478627fb698c83cc42a6bfff04423de56af0fb5d1302f74e6"

  url "https://github.com/kadaliao/quickedit/releases/download/v#{version}/quickedit-#{version}-arm64.dmg"
  name "QuickEdit"
  desc "极致快速的轻量编辑器，为灵活编辑而生"
  homepage "https://github.com/kadaliao/quickedit"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "QuickEdit.app"
  binary "#{appdir}/QuickEdit.app/Contents/Resources/qe"

  uninstall quit: "com.kadaliao.quickedit"

  zap trash: [
    "~/Library/Application Support/QuickEdit",
    "~/Library/Preferences/com.kadaliao.quickedit.plist",
    "~/Library/Saved Application State/com.kadaliao.quickedit.savedState",
  ]
end
