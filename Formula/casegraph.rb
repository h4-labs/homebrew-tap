class Casegraph < Formula
  desc "Pure-Go local dual-graph evidence workbench composing DFIR and audit CLIs over SQLite WAL"
  homepage "https://github.com/h4-labs/casegraph"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/casegraph/releases/download/v0.5.0/casegraph_0.5.0_darwin_arm64"
      sha256 "b150a0b37f8d54b06354642add5d1926c6f688d9e03873f3583e8433125fa5c6"
    else
      url "https://github.com/h4-labs/casegraph/releases/download/v0.5.0/casegraph_0.5.0_darwin_amd64"
      sha256 "d7f7f55d0af37b98d5764f5786fec4791f6a1e8b6ec1a19087f5466e6b8c0df4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/casegraph/releases/download/v0.5.0/casegraph_0.5.0_linux_arm64"
      sha256 "592ea7e2cebae8ac8e8516e8ee4cf9c3a891dcb4e962b75e8ae9595ddada39c2"
    else
      url "https://github.com/h4-labs/casegraph/releases/download/v0.5.0/casegraph_0.5.0_linux_amd64"
      sha256 "39288981058bff5cfbfd4be9d7ccaa024aa6d8fa7f040757fec50a131fd05ffe"
    end
  end

  def install
    bin_name = Dir["casegraph_*"].first
    bin.install bin_name => "casegraph"
  end

  test do
    assert_match "0.5.0", shell_output("#{bin}/casegraph version")
  end
end
