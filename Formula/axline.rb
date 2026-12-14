class Axline < Formula
  desc "让 AI agent 通过辅助功能树操作 macOS 应用：命令行、MCP 服务和内置 agent"
  homepage "https://github.com/kadaliao/axline"
  url "https://github.com/kadaliao/axline/releases/download/v0.8.0/axline-v0.8.0-macos-arm64.tar.gz"
  sha256 "cfbaecdf1f7466e4d89f24472841d3cb02c0d67386834bf2727bfd9c1a5984bf"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    # axline 在自己所在的目录里找 axline-mac，两个要放在一起。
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
    assert_match "usage: axline run", shell_output(bin/"axline")
  end
end
