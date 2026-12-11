class Ngm < Formula
  desc "用 React 和 CSS 写视频，在 GPU 上渲染，不用浏览器"
  homepage "https://github.com/kadaliao/ngm"
  url "https://github.com/kadaliao/ngm/releases/download/v0.1.0/ngm-v0.1.0-macos-arm64.tar.gz"
  sha256 "bbec6a4b88f722e5da018b7e7cd20569a8d088302ebcd83cdb5a6f5c6e2ddddf"
  # 源码是 MIT 或 Apache-2.0；程序静态链接了 x264（GPL-2.0-or-later），整体按 GPL 发布，
  # x264 的源码在同一个发布页上，各项许可见 NOTICE.md。
  license all_of: [
    { any_of: ["MIT", "Apache-2.0"] },
    "GPL-2.0-or-later",
  ]

  depends_on arch: :arm64
  depends_on macos: :tahoe

  def install
    bin.install "ngm"
    doc.install "NOTICE.md", "LICENSE-MIT", "LICENSE-APACHE", "COPYING.x264"
  end

  def caveats
    <<~EOS
      用到 WebM、MKV、Ogg、Opus、FLAC 文件的视频需要 ffmpeg：
        brew install ffmpeg
    EOS
  end

  test do
    (testpath/"hello.tsx").write <<~TSX
      import { AbsoluteFill, Composition, registerRoot } from "ngm";
      const Hello = () => <AbsoluteFill style={{ background: "#0b1023" }} />;
      registerRoot(() => (
        <Composition id="Hello" component={Hello} width={320} height={180} fps={30} durationInFrames={30} />
      ));
    TSX
    system bin/"ngm", "still", "hello.tsx", "-o", "hello.png"
    assert_path_exists testpath/"hello.png"
    system bin/"ngm", "render", "hello.tsx", "-o", "hello.mp4", "--encoder", "x264"
    assert_path_exists testpath/"hello.mp4"
  end
end
