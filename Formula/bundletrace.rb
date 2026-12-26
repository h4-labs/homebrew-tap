class Bundletrace < Formula
  desc "Offline deterministic Rust (oxc) analyzer for JS bundles, ASAR, VSIX/CRX, and HAR"
  homepage "https://github.com/h4-labs/bundletrace"
  version "0.3.0"
  license "Apache-2.0"

  # Prebuilt Linux x86_64 release binary (macOS bottles/tarballs will be added once CI macOS runners clear queue capacity).
  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bundletrace/releases/download/v0.3.0/bundletrace-v0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f6fae28b754ce92a171be8722d4dfab2f1f6427bcdcf18b3c1ba0ce338e154fd"
    end
  end

  def install
    bin.install "bundletrace"
  end

  test do
    assert_match "0.3.0", shell_output("#{bin}/bundletrace version")
  end
end
