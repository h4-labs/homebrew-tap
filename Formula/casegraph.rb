class Casegraph < Formula
  desc "Pure-Go local dual-graph evidence workbench composing DFIR and audit CLIs over SQLite WAL"
  homepage "https://github.com/h4-labs/casegraph"
  version "0.8.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/casegraph/releases/download/v0.8.4/casegraph_0.8.4_darwin_arm64"
      sha256 "45bdb1fbd5fe4fd1195f9f40480eaedc838fcc8ab24b1dba6930cc26b227b0cd"
    else
      url "https://github.com/h4-labs/casegraph/releases/download/v0.8.4/casegraph_0.8.4_darwin_amd64"
      sha256 "5bdf273604d77962c7358902ecf44251a90ed4d80dd4ccc7fe7809188b1c7272"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/casegraph/releases/download/v0.8.4/casegraph_0.8.4_linux_arm64"
      sha256 "6f2ce640c9c538bac10bd01bb2d6fd1293a9369d2cce6a8457285effe946c31a"
    else
      url "https://github.com/h4-labs/casegraph/releases/download/v0.8.4/casegraph_0.8.4_linux_amd64"
      sha256 "0a13a1f2ec1016fd7060b28e76b9443836475fd21f00a8886de9e90c166e2dde"
    end
  end

  def install
    bin_name = Dir["casegraph_*"].first
    bin.install bin_name => "casegraph"
  end

  test do
    assert_match "0.8.4", shell_output("#{bin}/casegraph version")
  end
end
