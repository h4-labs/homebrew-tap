class Bundletrace < Formula
  desc "Offline deterministic Rust (oxc) analyzer for JS bundles, Electron binaries, ASAR, VSIX/CRX, and HAR"
  homepage "https://github.com/h4-labs/bundletrace"
  version "0.17.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/h4-labs/bundletrace/archive/refs/tags/v0.17.0.tar.gz"
    sha256 "d53ce2b93051a62484c65c3ce4c8ea9fe32a82ac3deee103cf3ca04bb81d596a"
    depends_on "rust" => :build
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bundletrace/releases/download/v0.17.0/bundletrace-v0.17.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "06f68a8d0bfa831a4c03ae754f9ae8ac28a54233763dd32d2bc08d4d05d1e8d7"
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
    assert_match "0.17.0", shell_output("#{bin}/bundletrace version")
  end
end
