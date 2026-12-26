class Bundletrace < Formula
  desc "Offline deterministic Rust (oxc) analyzer for JS bundles, Electron binaries, ASAR, VSIX/CRX, and HAR"
  homepage "https://github.com/h4-labs/bundletrace"
  version "0.11.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/h4-labs/bundletrace/archive/refs/tags/v0.11.0.tar.gz"
    sha256 "e0240bd9c170ed2eb616e390c96309df5ac9eb8fe6ec2b77a8129692db81de6e"
    depends_on "rust" => :build
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bundletrace/releases/download/v0.11.0/bundletrace-v0.11.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "62f8c70ca37397736a39a1241d7e7c44f83c3155449827b0013dea625107ba7f"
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
    assert_match "0.11.0", shell_output("#{bin}/bundletrace version")
  end
end
