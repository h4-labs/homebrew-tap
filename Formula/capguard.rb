class Capguard < Formula
  desc "Zero-execution static capability auditor and caplock.json drift gate for Rust build.rs and proc-macro crates"
  homepage "https://github.com/h4-labs/capguard"
  version "0.1.1"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/capguard/releases/download/v0.1.1/capguard-v0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a88a742829fc05b2fd0b5082b0cee321f90aae74fd0189f37687587e959ce9a7"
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
