class Capguard < Formula
  desc "Zero-execution static capability auditor and caplock.json drift gate for Rust build.rs and proc-macro crates"
  homepage "https://github.com/h4-labs/capguard"
  version "0.1.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/capguard/releases/download/v0.1.0/capguard-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f210e7e7990140e16ecc4c5254a563518ecb1f597832e54faf80cf151e74b0f0"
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
