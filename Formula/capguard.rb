class Capguard < Formula
  desc "Zero-execution static capability auditor and caplock.json drift gate for Rust build.rs and proc-macro crates"
  homepage "https://github.com/h4-labs/capguard"
  version "0.1.2"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/capguard/releases/download/v0.1.2/capguard-v0.1.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1aea64eb9c631085e663fce996f0029156e96db7eb3f9bd6f8ea8582bbf6de4d"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/capguard/releases/download/v0.1.2/capguard-v0.1.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "86d6e359eeaf1a78802bf6e29b13af0b69b64baf5d427e07b5bc9d3fc8c93041"
    end
  end

  def install
    bin.install "capguard"
    bin.install "cargo-capguard" if File.exist?("cargo-capguard")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/capguard --version")
  end
end
