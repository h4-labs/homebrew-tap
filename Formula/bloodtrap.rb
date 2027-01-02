class Bloodtrap < Formula
  desc "Zero-authority pure-Blood static analyzer for runtime-trap, allocation-DoS, and parser-soundness defects"
  homepage "https://github.com/h4-labs/bloodtrap"
  version "0.2.3"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodtrap/releases/download/v0.2.3/bloodtrap-v0.2.3-linux-x86_64.tar.gz"
      sha256 "0d4bcf5a86cec849aa5a0a8e8368aa289de723e52ad6dff85c62da92eef15c75"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodtrap/releases/download/v0.2.3/bloodtrap-v0.2.3-linux-arm64.tar.gz"
      sha256 "279728239a87dcab69b8c72aa9f0015f56f27c80985e8c5eaf00810e3c4c2025"
    end
  end

  def install
    bin.install "bloodtrap"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bloodtrap --version")
  end
end
