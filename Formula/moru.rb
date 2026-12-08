class Moru < Formula
  desc "Zero-footprint Rust launcher for Claude Code, Codex CLI, Grok, and AGY with Moru Core"
  homepage "https://github.com/taehwandev/moru-cli"
  version "26.50.3"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/taehwandev/moru-cli/releases/download/#{version}/moru-aarch64-apple-darwin.tar.gz"
      sha256 "de5b774fbd1028e5a0cfe3cb6ba3184d7f4ff64cf047a1432457c481f5cea2a5"
    else
      url "https://github.com/taehwandev/moru-cli/releases/download/#{version}/moru-x86_64-apple-darwin.tar.gz"
      sha256 "4e72a4bae7abf6d2010102327c26764dc26304836447b6aa2b926135adce62b2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/taehwandev/moru-cli/releases/download/#{version}/moru-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "87c187fb1b1a54c4795e3ea7e1b20c035c22618b20f71af4537e28749345fd0b"
    else
      url "https://github.com/taehwandev/moru-cli/releases/download/#{version}/moru-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f5a79c8ce3b7f6ca5a47d3a1dfb9cf1b14ca675139002d8fed947455da168f29"
    end
  end

  def install
    bin.install "moru"
  end

  test do
    assert_match "moru #{version}", shell_output("#{bin}/moru --version")
  end
end
