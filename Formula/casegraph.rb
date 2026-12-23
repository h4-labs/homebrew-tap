class Casegraph < Formula
  desc "Pure-Go local dual-graph evidence workbench composing DFIR and audit CLIs over SQLite WAL"
  homepage "https://github.com/h4-labs/casegraph"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/casegraph/releases/download/v0.3.0/casegraph_0.3.0_darwin_arm64"
      sha256 "298fff12057e35e1190be4bb953f117681e95617cdf2bd6acd5d5d3adf58f222"
    else
      url "https://github.com/h4-labs/casegraph/releases/download/v0.3.0/casegraph_0.3.0_darwin_amd64"
      sha256 "1a774284224f1d8ffa47a327c095afc7e21331ed5aa4715a4a39f98a870bbd02"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/casegraph/releases/download/v0.3.0/casegraph_0.3.0_linux_arm64"
      sha256 "413a820c6a7800492be65ac519a4e4c9e581f9d64554d192994d19049ea705d9"
    else
      url "https://github.com/h4-labs/casegraph/releases/download/v0.3.0/casegraph_0.3.0_linux_amd64"
      sha256 "aa2bd1eab9df9a4c4e1303773f1b6a1ac4e1717db83bf540850a93175bcbca8d"
    end
  end

  def install
    bin_name = Dir["casegraph_*"].first
    bin.install bin_name => "casegraph"
  end

  test do
    assert_match "0.3.0", shell_output("#{bin}/casegraph version")
  end
end
