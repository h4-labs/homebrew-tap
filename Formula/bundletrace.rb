class Bundletrace < Formula
  desc "Offline deterministic Rust (oxc) analyzer for JS bundles, ASAR, VSIX/CRX, and HAR"
  homepage "https://github.com/h4-labs/bundletrace"
  version "0.6.0"
  license "Apache-2.0"

  # Prebuilt Linux x86_64 release binary (macOS bottles/tarballs will be added once CI macOS runners clear queue capacity).
  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bundletrace/releases/download/v0.6.0/bundletrace-v0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d06b40bc903afc5c1a97a436446b80561a6ee873fd09e8f2076e33f7c7deec4d"
    end
  end

  def install
    bin.install "bundletrace"
  end

  test do
    assert_match "0.6.0", shell_output("#{bin}/bundletrace version")
  end
end
