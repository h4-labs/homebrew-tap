class Bloodtrap < Formula
  desc "Zero-authority pure-Blood static analyzer for runtime-trap, allocation-DoS, and parser-soundness defects"
  homepage "https://github.com/h4-labs/bloodtrap"
  version "0.4.1"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodtrap/releases/download/v0.4.1/bloodtrap-v0.4.1-linux-x86_64.tar.gz"
      sha256 "48179bbd859e6f54f7a66678c6e675f33541f8018d8ba4295e7376094192492d"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodtrap/releases/download/v0.4.1/bloodtrap-v0.4.1-linux-arm64.tar.gz"
      sha256 "0a72c484be12ddfa96b952163b4a4a3d252b8e31d1f9c5fb90f9640868689f05"
    end
  end

  def install
    bin.install "bloodtrap"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bloodtrap --version")
  end
end
