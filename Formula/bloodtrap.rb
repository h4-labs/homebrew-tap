class Bloodtrap < Formula
  desc "Zero-authority pure-Blood static analyzer for runtime-trap, allocation-DoS, and parser-soundness defects"
  homepage "https://github.com/h4-labs/bloodtrap"
  version "0.4.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodtrap/releases/download/v0.4.0/bloodtrap-v0.4.0-linux-x86_64.tar.gz"
      sha256 "b5dbb66e599ebee815344c4eff382521229e919b1e199d11a405641d08509473"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodtrap/releases/download/v0.4.0/bloodtrap-v0.4.0-linux-arm64.tar.gz"
      sha256 "136ce4b431738c5d4c84f5c4ef02526d1c873fdc188f7a52debbaf9cb87d57a3"
    end
  end

  def install
    bin.install "bloodtrap"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bloodtrap --version")
  end
end
