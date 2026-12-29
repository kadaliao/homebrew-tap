class Sessift < Formula
  desc "搜索、浏览、恢复多台机器上的 AI 编程助手会话"
  homepage "https://github.com/kadaliao/sessift"
  url "https://github.com/kadaliao/sessift/releases/download/v0.7.0/sessift-v0.7.0-aarch64-apple-darwin.tar.gz"
  sha256 "f20151f0a28428225d0854758755f0bf84675925b8623f5cfd9e09ecd240f198"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "sessift"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sessift --version")
  end
end
