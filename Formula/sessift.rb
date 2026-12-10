class Sessift < Formula
  desc "搜索、浏览、恢复多台机器上的 AI 编程助手会话"
  homepage "https://github.com/kadaliao/sessift"
  url "https://github.com/kadaliao/sessift/releases/download/v0.6.0/sessift-v0.6.0-aarch64-apple-darwin.tar.gz"
  sha256 "dedc9d5f0decf47b67be1a43a80863d7e9c5e24132877dbf9891cee68888ef99"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "sessift"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sessift --version")
  end
end
