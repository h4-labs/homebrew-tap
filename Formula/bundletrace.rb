class Bundletrace < Formula
  desc "Offline deterministic Rust (oxc) analyzer for JS bundles, Electron binaries, ASAR, VSIX/CRX, and HAR"
  homepage "https://github.com/h4-labs/bundletrace"
  version "0.16.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/h4-labs/bundletrace/archive/refs/tags/v0.16.0.tar.gz"
    sha256 "50cf66eca1fb6e6d4d7e0c718fa958ec97f04332ee2c0225744122b4f849dfb0"
    depends_on "rust" => :build
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bundletrace/releases/download/v0.16.0/bundletrace-v0.16.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bf7d52af7d4604af93aa2ecd227d22e8105432ec0421d2e5e5c50209d052fe3c"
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
    assert_match "0.16.0", shell_output("#{bin}/bundletrace version")
  end
end
