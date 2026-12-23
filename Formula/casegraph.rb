class Casegraph < Formula
  desc "Pure-Go local dual-graph evidence workbench composing DFIR and audit CLIs over SQLite WAL"
  homepage "https://github.com/h4-labs/casegraph"
  version "0.5.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/casegraph/releases/download/v0.5.1/casegraph_0.5.1_darwin_arm64"
      sha256 "8c0fd2098df6208b887b7bfd763dac81f47547a38b1a839e2d2cb9b6c7888e13"
    else
      url "https://github.com/h4-labs/casegraph/releases/download/v0.5.1/casegraph_0.5.1_darwin_amd64"
      sha256 "0d098fa12c637575347d46298605193b5f09c285a0dbdcd11b77d326ba97bc67"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/casegraph/releases/download/v0.5.1/casegraph_0.5.1_linux_arm64"
      sha256 "f95e45eead1bc04a810a92ba7e5985bd8cb12155b5158630b796d2a662b867db"
    else
      url "https://github.com/h4-labs/casegraph/releases/download/v0.5.1/casegraph_0.5.1_linux_amd64"
      sha256 "52a51e34394fbdbcbed9018d8dba508444df7af4dd6ded9c7d3b5d2f4b5bad1c"
    end
  end

  def install
    bin_name = Dir["casegraph_*"].first
    bin.install bin_name => "casegraph"
  end

  test do
    assert_match "0.5.1", shell_output("#{bin}/casegraph version")
  end
end
