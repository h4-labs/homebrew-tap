class Bundletrace < Formula
  desc "Offline deterministic Rust (oxc) analyzer for JS bundles, Electron binaries, ASAR, VSIX/CRX, and HAR"
  homepage "https://github.com/h4-labs/bundletrace"
  version "0.18.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/h4-labs/bundletrace/archive/refs/tags/v0.18.0.tar.gz"
    sha256 "4b5a0d693744dc1cc9bc532d4da02331fae6399bb9974f0d85cddb36a4bccbe0"
    depends_on "rust" => :build
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bundletrace/releases/download/v0.18.0/bundletrace-v0.18.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "66f54b3f1679ec2ab5a4c5d70f6fa9e9bfe7b6269919bb508fc76a9d4cb50441"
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
    assert_match version.to_s, shell_output("#{bin}/bundletrace --version")
  end
end
