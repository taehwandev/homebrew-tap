class Moru < Formula
  desc "Zero-footprint Rust launcher for Claude Code, Codex CLI, Grok, and AGY with Moru Core"
  homepage "https://github.com/getmoru/moru-cli"
  version "26.50.4"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/getmoru/moru-cli/releases/download/v#{version}/moru-aarch64-apple-darwin.tar.gz"
      sha256 "806b2dc23f6d41265239f2e702e0b8ef8e5ba9c3ca31e8c1b121054ee3a57f8a"
    else
      url "https://github.com/getmoru/moru-cli/releases/download/v#{version}/moru-x86_64-apple-darwin.tar.gz"
      sha256 "07f6a07eaf0939b9091ae58ec0c80435b18530eb63abc445b761314b08422833"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/getmoru/moru-cli/releases/download/v#{version}/moru-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f1a2eb15827fbb797621a86d7db07ce53aed0b9b24c886fa28639bbd7d4cfc59"
    else
      url "https://github.com/getmoru/moru-cli/releases/download/v#{version}/moru-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b21e7ae55841dbf19fca75ecdcdcd9944dd91af31ba39411b14ece4271fd8f5a"
    end
  end

  def install
    bin.install "moru"
  end

  test do
    assert_match "moru #{version}", shell_output("#{bin}/moru --version")
  end
end
