class Bloodtrap < Formula
  desc "Zero-authority pure-Blood static analyzer for runtime-trap, allocation-DoS, and parser-soundness defects"
  homepage "https://github.com/h4-labs/bloodtrap"
  version "0.4.2"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodtrap/releases/download/v0.4.2/bloodtrap-v0.4.2-linux-x86_64.tar.gz"
      sha256 "ebc04d37289a8a68255737749543b163712bf5bcf5d0d614c93518636f1d3eda"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodtrap/releases/download/v0.4.2/bloodtrap-v0.4.2-linux-arm64.tar.gz"
      sha256 "81ad71af87dd501b337ac7534d991b0926ae67c9be14f6e334f72a0f806d7148"
    end
  end

  def install
    bin.install "bloodtrap"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bloodtrap --version")
  end
end
