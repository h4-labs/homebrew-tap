class Bundletrace < Formula
  desc "Offline deterministic Rust (oxc) analyzer for JS bundles, Electron binaries, ASAR, VSIX/CRX, and HAR"
  homepage "https://github.com/h4-labs/bundletrace"
  version "0.20.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/h4-labs/bundletrace/archive/refs/tags/v0.20.0.tar.gz"
    sha256 "3c7abebbabd0e16a1c3f43473b7a6c47749dcf36910a5a360513b4e198391b98"
    depends_on "rust" => :build
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bundletrace/releases/download/v0.20.0/bundletrace-v0.20.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cebc456ddaba4b900199a22a5a83e73e23f494acc25ac179862c03baf48d7e1c"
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
