class Bundletrace < Formula
  desc "Offline deterministic Rust (oxc) analyzer for JS bundles, Electron binaries, ASAR, VSIX/CRX, and HAR"
  homepage "https://github.com/h4-labs/bundletrace"
  version "0.9.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/h4-labs/bundletrace/archive/refs/tags/v0.9.0.tar.gz"
    sha256 "a50e134919b609a91585e7f9b2974d92487e92ba09b853dbcd768812c8fb6b87"
    depends_on "rust" => :build
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bundletrace/releases/download/v0.9.0/bundletrace-v0.9.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c0f073e9225843d134a8dbaceef15d6d091257c665be50f3dba5b284008cfc26"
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
    assert_match "0.9.0", shell_output("#{bin}/bundletrace version")
  end
end
