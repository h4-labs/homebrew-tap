class Bloodtrap < Formula
  desc "Zero-authority pure-Blood static analyzer for runtime-trap, allocation-DoS, and parser-soundness defects"
  homepage "https://github.com/h4-labs/bloodtrap"
  version "0.3.1"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodtrap/releases/download/v0.3.1/bloodtrap-v0.3.1-linux-x86_64.tar.gz"
      sha256 "bd00d857bfed6c0aace90a02559c64d5ee44384838e7f42956a61affd11b1b01"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodtrap/releases/download/v0.3.1/bloodtrap-v0.3.1-linux-arm64.tar.gz"
      sha256 "1905b0cae8ac48c651e4c342252a0d4c1a58921c4b045c0cb02546c76293e6ab"
    end
  end

  def install
    bin.install "bloodtrap"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bloodtrap --version")
  end
end
