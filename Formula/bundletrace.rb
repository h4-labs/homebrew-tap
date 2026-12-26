class Bundletrace < Formula
  desc "Offline deterministic Rust (oxc) analyzer for JS bundles, Electron binaries, ASAR, VSIX/CRX, and HAR"
  homepage "https://github.com/h4-labs/bundletrace"
  version "0.8.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/h4-labs/bundletrace/archive/refs/tags/v0.8.0.tar.gz"
    sha256 "4684a126f5de9f4cf367798b58317f59dd42f8ce1eda2c06f6758d53b2b65be6"
    depends_on "rust" => :build
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bundletrace/releases/download/v0.8.0/bundletrace-v0.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0524e933d2335965d0bf182f2f468747451bfe88082dfada8f2a7793504d8634"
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
    assert_match "0.8.0", shell_output("#{bin}/bundletrace version")
  end
end
