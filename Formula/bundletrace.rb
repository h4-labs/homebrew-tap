class Bundletrace < Formula
  desc "Offline deterministic Rust (oxc) analyzer for JS bundles, Electron binaries, ASAR, VSIX/CRX, and HAR"
  homepage "https://github.com/h4-labs/bundletrace"
  version "0.10.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/h4-labs/bundletrace/archive/refs/tags/v0.10.0.tar.gz"
    sha256 "9d7a4e046e435be8c722764332827efc41008509e7b9432a4e0bb641a414b982"
    depends_on "rust" => :build
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bundletrace/releases/download/v0.10.0/bundletrace-v0.10.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a1731d4f8934bdda3474c72a88bcf18e5fe3ec199bad06fdc9a93713570a628c"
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
    assert_match "0.10.0", shell_output("#{bin}/bundletrace version")
  end
end
