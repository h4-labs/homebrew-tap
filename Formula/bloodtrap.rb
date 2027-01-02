class Bloodtrap < Formula
  desc "Zero-authority pure-Blood static analyzer for runtime-trap, allocation-DoS, and parser-soundness defects"
  homepage "https://github.com/h4-labs/bloodtrap"
  version "0.2.6"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodtrap/releases/download/v0.2.6/bloodtrap-v0.2.6-linux-x86_64.tar.gz"
      sha256 "89bfe516866841dc3f266487df6b5eaf726aadd2cbe6d740958bfa30be983535"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodtrap/releases/download/v0.2.6/bloodtrap-v0.2.6-linux-arm64.tar.gz"
      sha256 "83f35e8a03177f7da3d14955a121675536ce9451fbe8468924405497ce457ff4"
    end
  end

  def install
    bin.install "bloodtrap"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bloodtrap --version")
  end
end
