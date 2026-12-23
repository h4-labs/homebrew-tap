class Casegraph < Formula
  desc "Pure-Go local dual-graph evidence workbench composing DFIR and audit CLIs over SQLite WAL"
  homepage "https://github.com/h4-labs/casegraph"
  version "0.8.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/casegraph/releases/download/v0.8.0/casegraph_0.8.0_darwin_arm64"
      sha256 "5b60d3283dd857ac1554d9fb846e8b1abe51227db4d64bd313fdb8fb1023664a"
    else
      url "https://github.com/h4-labs/casegraph/releases/download/v0.8.0/casegraph_0.8.0_darwin_amd64"
      sha256 "ea03d868a21d3fb14cb63d248f838ddd3815a2a7492e2550e3ae457806778964"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/casegraph/releases/download/v0.8.0/casegraph_0.8.0_linux_arm64"
      sha256 "4b4cf8a7bdf88ec558aa4a2e0c63b1d7d67a5f72976cfcc6e98e839d42912d04"
    else
      url "https://github.com/h4-labs/casegraph/releases/download/v0.8.0/casegraph_0.8.0_linux_amd64"
      sha256 "89795b90549e96430f35992cadea77e3b549ae6e6806333e5c1f91ee31f0064f"
    end
  end

  def install
    bin_name = Dir["casegraph_*"].first
    bin.install bin_name => "casegraph"
  end

  test do
    assert_match "0.8.0", shell_output("#{bin}/casegraph version")
  end
end
