class Moru < Formula
  desc "Zero-footprint Rust launcher for Claude Code, Codex CLI, Grok, and AGY with Moru Core"
  homepage "https://github.com/taehwandev/moru-cli"
  version "26.50.2"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/taehwandev/moru-cli/releases/download/v#{version}/moru-aarch64-apple-darwin.tar.gz"
      sha256 "22028669a777ee3eec47a95693cbea442091fdff9ca0f4fcbe7b06f64ed9d95a"
    else
      url "https://github.com/taehwandev/moru-cli/releases/download/v#{version}/moru-x86_64-apple-darwin.tar.gz"
      sha256 "7626fa904eb8813d445053b75be1f98aa00c3f776db9a00cc21d3ec3a1352813"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/taehwandev/moru-cli/releases/download/v#{version}/moru-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3ca8d32e5656af685495267978afccba0911b4c415f78cd5e6dcd57386daee06"
    else
      url "https://github.com/taehwandev/moru-cli/releases/download/v#{version}/moru-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9b295238f238bc57b99e849a17a7e8d2ba5be9d0c87bb78020fd4b66291f6ff5"
    end
  end

  def install
    bin.install "moru"
  end

  test do
    assert_match "moru #{version}", shell_output("#{bin}/moru --version")
  end
end
