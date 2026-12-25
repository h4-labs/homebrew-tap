class Casegraph < Formula
  desc "Pure-Go local dual-graph evidence workbench composing DFIR and audit CLIs over SQLite WAL"
  homepage "https://github.com/h4-labs/casegraph"
  version "0.9.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/casegraph/releases/download/v0.9.0/casegraph_0.9.0_darwin_arm64"
      sha256 "b6912f52658695eb4e55ced92ee6745be70ef98505f398c9c00e250f9a2c14d8"
    else
      url "https://github.com/h4-labs/casegraph/releases/download/v0.9.0/casegraph_0.9.0_darwin_amd64"
      sha256 "b4b188748782f61aeed3f906faf2e9e7a607128aa1b3b8becf8652121f86094c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/casegraph/releases/download/v0.9.0/casegraph_0.9.0_linux_arm64"
      sha256 "4ceaa7dfe1dcb6274e06a9ee3a6de041f0a5e702d5a9cfb95ecff9b0ad26a661"
    else
      url "https://github.com/h4-labs/casegraph/releases/download/v0.9.0/casegraph_0.9.0_linux_amd64"
      sha256 "0b927550a81f543841e8ed9cb6606dc4f889d38c272777d515f80d35e11f4e1b"
    end
  end

  def install
    bin_name = Dir["casegraph_*"].first
    bin.install bin_name => "casegraph"
  end

  test do
    assert_match "0.9.0", shell_output("#{bin}/casegraph version")
  end
end
