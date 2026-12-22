class Tizi < Formula
  desc "填好机场订阅就能用：国内直连、海外走代理（基于 Mihomo）"
  homepage "https://github.com/kadaliao/Tizi"
  # 默认是 Linux 的包，Mac 在 on_macos 里按芯片换成自己的。
  url "https://github.com/kadaliao/Tizi/releases/download/v1.2.2/tizi-linux-amd64.tar.gz"
  version "1.2.2"
  sha256 "b8f7aca1cfe9217f123b27feb79b1cc84831cae8bb06e96f461b42e808b337c2"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/kadaliao/Tizi/releases/download/v#{version}/tizi-darwin-arm64.tar.gz"
      sha256 "75787af8c1f5cc68e58f6f1fe5e2d533e67540b5a3a26c805dcfbd84a5f3848a"
    end
    on_intel do
      url "https://github.com/kadaliao/Tizi/releases/download/v#{version}/tizi-darwin-amd64.tar.gz"
      sha256 "03607a090252d69c40413f9bb40fcc3736224f2dddbf8285f1d4c892f6a7422b"
    end
  end

  on_linux do
    depends_on arch: :x86_64
  end

  def install
    bin.install "tizi"
  end

  def caveats
    <<~EOS
      更新请用 brew upgrade tizi。
      Mac 上想要桌面版：brew install --cask kadaliao/tap/tizi-desktop
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tizi version")
  end
end
