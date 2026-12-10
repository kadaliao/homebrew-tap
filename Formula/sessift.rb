class Sessift < Formula
  desc "搜索、浏览、恢复多台机器上的 AI 编程助手会话"
  homepage "https://github.com/kadaliao/sessift"
  url "https://github.com/kadaliao/sessift/releases/download/v0.6.2/sessift-v0.6.2-aarch64-apple-darwin.tar.gz"
  sha256 "4fa181db355eed04bb66321888849ac1eef1baaceb5d50109073b2a081059862"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "sessift"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sessift --version")
  end
end
