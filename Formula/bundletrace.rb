class Bundletrace < Formula
  desc "Offline deterministic Rust (oxc) analyzer for JS bundles, Electron binaries, ASAR, VSIX/CRX, and HAR"
  homepage "https://github.com/h4-labs/bundletrace"
  version "0.12.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/h4-labs/bundletrace/archive/refs/tags/v0.12.0.tar.gz"
    sha256 "0eef5228fb6e83d792d45d2c4ebc31e8adb7609b2e2fa5d686108654386087b5"
    depends_on "rust" => :build
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bundletrace/releases/download/v0.12.0/bundletrace-v0.12.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9a2ed5134532d996d69029ad9e9b93f3ba9584b715565705ab8ef70d4aebf264"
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
    assert_match "0.12.0", shell_output("#{bin}/bundletrace version")
  end
end
