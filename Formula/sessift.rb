class Sessift < Formula
  desc "搜索、浏览、恢复多台机器上的 AI 编程助手会话"
  homepage "https://github.com/kadaliao/sessift"
  url "https://github.com/kadaliao/sessift/releases/download/v0.6.1/sessift-v0.6.1-aarch64-apple-darwin.tar.gz"
  sha256 "1d8074f373e24a5cb53086fc1d477355008082e9c9cb810068da934d2a7c5b88"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "sessift"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sessift --version")
  end
end
