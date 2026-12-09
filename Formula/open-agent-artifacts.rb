class OpenAgentArtifacts < Formula
  desc "团队和 AI agent 共用的作品库：agent 经 MCP 发布作品，人在浏览器里看、改、评论"
  homepage "https://github.com/kadaliao/open-agent-artifacts"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  # 发布页的压缩包里是一个目录，二进制在里面（网页已经打进二进制）。
  on_macos do
    on_arm do
      url "https://github.com/kadaliao/open-agent-artifacts/releases/download/v0.6.1/open-agent-artifacts-v0.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "c2c439f2a0e09bf301540c8adf18537d8aefbdb8de80fc3975082bb4355d215d"
    end
    on_intel do
      url "https://github.com/kadaliao/open-agent-artifacts/releases/download/v0.6.1/open-agent-artifacts-v0.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "16d16a96a13591f8828dc19d6a4e87c2a80dd73ac7dbf73471329e29496ebfe1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kadaliao/open-agent-artifacts/releases/download/v0.6.1/open-agent-artifacts-v0.6.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "77e93a8e4d077311e7a69b17e63404346456c72b4582dbc6b937db2201a500c4"
    end
    on_intel do
      url "https://github.com/kadaliao/open-agent-artifacts/releases/download/v0.6.1/open-agent-artifacts-v0.6.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f43d71f1b08780d3fea77e26497e50e1fed8e7d853df61468ddce51ab7ceff05"
    end
  end

  def install
    bin.install "open-agent-artifacts"
    # 改名前的命令名，指到新的：老脚本、改名前 brew services 留下的服务照样能用（0.5.x 期间留着）
    bin.install_symlink "open-agent-artifacts" => "open-agent-docs"
  end

  # 从 open-agent-docs 升级上来：旧数据目录还在、新的还没有时，新目录做成指向旧目录的软链接（不搬数据）。
  # 新装的建一个空目录（brew services 要它做工作目录）
  def post_install
    old = var/"open-agent-docs"
    new = var/"open-agent-artifacts"
    return if new.exist? || new.symlink?

    if old.directory?
      new.make_symlink(old)
    else
      new.mkpath
    end
  end

  # brew services start open-agent-artifacts：数据放在 #{var}/open-agent-artifacts，只监听本机 8848
  service do
    run [opt_bin/"open-agent-artifacts", "serve"]
    environment_variables OAA_DATA_DIR: var/"open-agent-artifacts", OAA_HOST: "127.0.0.1", OAA_PORT: "8848"
    keep_alive true
    working_dir var/"open-agent-artifacts"
    log_path var/"log/open-agent-artifacts.log"
    error_log_path var/"log/open-agent-artifacts.log"
  end

  def caveats
    <<~EOS
      先建一个管理员（密码在终端里输入），再当服务启动：
        open-agent-artifacts user add --email me@example.com --name 我 --role owner --data-dir #{var}/open-agent-artifacts
        brew services start open-agent-artifacts
      然后打开 http://127.0.0.1:8848 登录。数据在 #{var}/open-agent-artifacts，日志在 #{var}/log/open-agent-artifacts.log。

      从 open-agent-docs 升级上来的：数据目录 #{var}/open-agent-artifacts 指向原来的 #{var}/open-agent-docs，数据不用搬。
      原来用 brew services 跑的，换成新名字的服务：
        brew services stop open-agent-docs
        brew services start open-agent-artifacts

      只在自己电脑上用、不想登录：OAA_AUTH=none open-agent-artifacts serve
      各语言的 SDK（Python、Go、Rust、JS）：https://github.com/kadaliao/open-agent-artifacts/blob/main/docs/zh/sdks.md
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/open-agent-artifacts --version")
    assert_match version.to_s, shell_output("#{bin}/open-agent-docs --version")

    port = free_port
    pid = spawn({ "OAA_DATA_DIR" => testpath/"data", "OAA_PORT" => port.to_s, "OAA_AUTH" => "none" },
                bin/"open-agent-artifacts", "serve")
    begin
      output = ""
      30.times do
        sleep 1
        output = shell_output("curl -fsS http://127.0.0.1:#{port}/api/v1/auth/config 2>/dev/null || true")
        break if output.include?("mode")
      end
      assert_match "\"mode\":\"none\"", output
    ensure
      Process.kill("TERM", pid)
      Process.wait(pid)
    end
  end
end
