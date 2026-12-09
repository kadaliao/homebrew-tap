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
      url "https://github.com/kadaliao/open-agent-artifacts/releases/download/v0.6.0/open-agent-artifacts-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "a4cb28cbbc2f9a440484a6d0a067471b78d449884b2838383cea5a5840397db4"
    end
    on_intel do
      url "https://github.com/kadaliao/open-agent-artifacts/releases/download/v0.6.0/open-agent-artifacts-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "9e9dc9c318739da3366ead9acb000cbef30bf32105b97ee5d004c7ea838b2dac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kadaliao/open-agent-artifacts/releases/download/v0.6.0/open-agent-artifacts-v0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1ce602ef590b21be0e62b9ac8e6e47675b8d2ffa4d35095d77b97b179e4d83cc"
    end
    on_intel do
      url "https://github.com/kadaliao/open-agent-artifacts/releases/download/v0.6.0/open-agent-artifacts-v0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1802c5c67d1caedd53364572e3b0d18e842ef862aa67c674e321592efa9d4e54"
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
