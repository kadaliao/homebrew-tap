class Axline < Formula
  desc "让 AI agent 通过辅助功能树操作 macOS 应用：命令行、MCP 服务和内置 agent"
  homepage "https://github.com/kadaliao/axline"
  license "MIT"

  # 每种芯片一个压缩包。url 写全版本号，scripts/bump.py 才能改它们，并按顺序给每个 url 重算下面的 sha256。
  on_arm do
    url "https://github.com/kadaliao/axline/releases/download/v0.9.1/axline-v0.9.1-macos-arm64.tar.gz"
    sha256 "1dd35e6832956df1abfe81b8fc785e7043a877a50222ae84c9cc69144ebb7f31"
  end
  on_intel do
    url "https://github.com/kadaliao/axline/releases/download/v0.9.1/axline-v0.9.1-macos-x86_64.tar.gz"
    sha256 "5badde85acca365a10aaf56cc470ca4921d907371e83bc4d21b913bde239be65"
  end

  depends_on macos: :ventura

  def install
    # axline 在自己所在的目录里找 axline-mac，两个要放在一起。
    # 压缩包里的两个文件已经做过 ad hoc 签名（release.sh 签好并校验）；brew 装公式不加隔离属性，也不改这两个文件，
    # 所以不用像 install.sh 那样再签一次。
    libexec.install "axline", "axline-mac"
    bin.install_symlink libexec/"axline"
  end

  def caveats
    <<~EOS
      给运行 axline 的终端或 App 打开「辅助功能」权限（截图回退还需要「屏幕录制」）：
        系统设置 > 隐私与安全性
      然后运行 axline doctor。
      MCP 服务：command = #{opt_bin}/axline，args = ["mcp"]

      0.7.2 及以前这个软件叫 ocu。不再安装 ocu 这个命令（另一个项目也用这个名字）；
      MCP 配置里写的 .../opt/ocu/bin/ocu 要改成上面的路径。OCU_* 环境变量仍然可用。
    EOS
  end

  test do
    assert_match "axline #{version}", shell_output("#{bin}/axline --version")
  end
end
