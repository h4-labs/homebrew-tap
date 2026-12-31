class Bundletrace < Formula
  desc "Offline deterministic Rust (oxc) analyzer for JS bundles, Electron binaries, ASAR, VSIX/CRX, and HAR"
  homepage "https://github.com/h4-labs/bundletrace"
  version "0.15.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/h4-labs/bundletrace/archive/refs/tags/v0.15.0.tar.gz"
    sha256 "f9a9dcd8fe81df2ceff982a70afac74d623a92ebd250833c30c2cb3d2f360093"
    depends_on "rust" => :build
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bundletrace/releases/download/v0.15.0/bundletrace-v0.15.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1998c4b4f9667da281efc3dcaa5e2599fb006c8f05960ca1ea02cee8f9185aa6"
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
    assert_match "0.15.0", shell_output("#{bin}/bundletrace version")
  end
end
