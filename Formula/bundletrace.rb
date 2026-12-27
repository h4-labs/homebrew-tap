class Bundletrace < Formula
  desc "Offline deterministic Rust (oxc) analyzer for JS bundles, Electron binaries, ASAR, VSIX/CRX, and HAR"
  homepage "https://github.com/h4-labs/bundletrace"
  version "0.13.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/h4-labs/bundletrace/archive/refs/tags/v0.13.0.tar.gz"
    sha256 "99f5e0eeafca8aa0709fa0299d574724096fcfc6c947336460cec22cd4770902"
    depends_on "rust" => :build
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bundletrace/releases/download/v0.13.0/bundletrace-v0.13.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "de0767e29f3ce4546de016bd855fa3e645cd6f1a9caf7a9920c2e73cced6f4cd"
    end
  end

  def install
    if OS.mac?
      system "cargo", "install", *std_cargo_args(path: "crates/bundletrace")
    else
      bin.install "bundletrace"
    end
  end

  test do
    assert_match "0.13.0", shell_output("#{bin}/bundletrace version")
  end
end
