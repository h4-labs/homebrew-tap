class Bundletrace < Formula
  desc "Offline deterministic Rust (oxc) analyzer for JS bundles, Electron binaries, ASAR, VSIX/CRX, and HAR"
  homepage "https://github.com/h4-labs/bundletrace"
  version "0.19.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/h4-labs/bundletrace/archive/refs/tags/v0.19.0.tar.gz"
    sha256 "8668284cafc554558006380f5caebbc125def66dec97b04407c067b1a4f48ff6"
    depends_on "rust" => :build
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bundletrace/releases/download/v0.19.0/bundletrace-v0.19.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bb8f1008828d1decb9f2b07b90288d35393825af1c3c4d11c3393a868c0d553f"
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
