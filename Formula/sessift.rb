class Sessift < Formula
  desc "搜索、浏览、恢复多台机器上的 AI 编程助手会话"
  homepage "https://github.com/kadaliao/sessift"
  url "https://github.com/kadaliao/sessift/releases/download/v0.5.0/sessift-v0.5.0-aarch64-apple-darwin.tar.gz"
  sha256 "9d59c6caad65118012ec868a5af5668fe6d086d78c2c0d0402b8d1514c578474"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "sessift"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sessift --version")
  end
end
