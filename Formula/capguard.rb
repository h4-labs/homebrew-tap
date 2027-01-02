class Capguard < Formula
  desc "Zero-execution static capability auditor and caplock.json drift gate for Rust build.rs and proc-macro crates"
  homepage "https://github.com/h4-labs/capguard"
  version "0.1.3"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/capguard/releases/download/v0.1.3/capguard-v0.1.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2478c4d0df94394849132fc8b7b44c2bbf1b9432f17404ae3ac10c8560ff7894"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/capguard/releases/download/v0.1.3/capguard-v0.1.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "010d9110672f7c252f93a76f1e79f91ddd953846c6fe69078524ec8635bd7212"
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
