class Sessift < Formula
  desc "搜索、浏览、恢复多台机器上的 AI 编程助手会话"
  homepage "https://github.com/kadaliao/sessift"
  url "https://github.com/kadaliao/sessift/releases/download/v0.6.3/sessift-v0.6.3-aarch64-apple-darwin.tar.gz"
  sha256 "998984a3a93cae365400955b573a606beafaba80d1e9e3b3094b4a4a1f0a85ef"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "sessift"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sessift --version")
  end
end
