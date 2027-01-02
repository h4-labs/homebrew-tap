class Bloodtrap < Formula
  desc "Zero-authority pure-Blood static analyzer for runtime-trap, allocation-DoS, and parser-soundness defects"
  homepage "https://github.com/h4-labs/bloodtrap"
  version "0.3.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodtrap/releases/download/v0.3.0/bloodtrap-v0.3.0-linux-x86_64.tar.gz"
      sha256 "68ce8b06b5132d444f3c648fc643f72a8bd3ea38cce40d969dba29c416525107"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodtrap/releases/download/v0.3.0/bloodtrap-v0.3.0-linux-arm64.tar.gz"
      sha256 "8c9b876ba0f97aa815d4ae722aac269b5ad71441cbdae0b96d4553924bc6143b"
    end
  end

  def install
    bin.install "bloodtrap"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bloodtrap --version")
  end
end
