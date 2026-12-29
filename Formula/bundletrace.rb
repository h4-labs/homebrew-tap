class Bundletrace < Formula
  desc "Offline deterministic Rust (oxc) analyzer for JS bundles, Electron binaries, ASAR, VSIX/CRX, and HAR"
  homepage "https://github.com/h4-labs/bundletrace"
  version "0.14.1"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/h4-labs/bundletrace/archive/refs/tags/v0.14.1.tar.gz"
    sha256 "96a23d34e840ad328f931ce1c6b578cab526be9195571fe5038bf8fbdb345dab"
    depends_on "rust" => :build
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bundletrace/releases/download/v0.14.1/bundletrace-v0.14.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cd103b95cf90798a52ccf1a8d29f92f2f800370099768b377162ad81f6c7870b"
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
    assert_match "0.14.1", shell_output("#{bin}/bundletrace version")
  end
end
