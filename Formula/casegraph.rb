class Casegraph < Formula
  desc "Pure-Go local dual-graph evidence workbench composing DFIR and audit CLIs over SQLite WAL"
  homepage "https://github.com/h4-labs/casegraph"
  version "0.8.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/casegraph/releases/download/v0.8.3/casegraph_0.8.3_darwin_arm64"
      sha256 "45df4985b6b8279cf80229a0e373e8f5636c54a2202a7e0e26360b9ce201aec5"
    else
      url "https://github.com/h4-labs/casegraph/releases/download/v0.8.3/casegraph_0.8.3_darwin_amd64"
      sha256 "6ed0865734ef4ce9531e1115bb30d541fc85f1058d9e47ee2b89936b596259bf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/casegraph/releases/download/v0.8.3/casegraph_0.8.3_linux_arm64"
      sha256 "c2d9f6a4b0c6cc463b265572db7968b22806aa54258a5e36d31c3cf8a5bc867c"
    else
      url "https://github.com/h4-labs/casegraph/releases/download/v0.8.3/casegraph_0.8.3_linux_amd64"
      sha256 "77d170276aef55405e906f79635ff95023b11185cae04dfe7e399ae401424a7e"
    end
  end

  def install
    bin_name = Dir["casegraph_*"].first
    bin.install bin_name => "casegraph"
  end

  test do
    assert_match "0.8.3", shell_output("#{bin}/casegraph version")
  end
end
