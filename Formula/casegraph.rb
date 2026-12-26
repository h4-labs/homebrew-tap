class Casegraph < Formula
  desc "Pure-Go local dual-graph evidence workbench composing DFIR and audit CLIs over SQLite WAL"
  homepage "https://github.com/h4-labs/casegraph"
  version "0.10.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/casegraph/releases/download/v0.10.0/casegraph_0.10.0_darwin_arm64"
      sha256 "27494766ab08032d92bda438b5dd776af4f620cdab91d017e814ef03ec0d6515"
    else
      url "https://github.com/h4-labs/casegraph/releases/download/v0.10.0/casegraph_0.10.0_darwin_amd64"
      sha256 "1d7bc692799f1f42cb7c3a0d0eb96330ae5a6cc7d9fee262de145b9b450f1543"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/casegraph/releases/download/v0.10.0/casegraph_0.10.0_linux_arm64"
      sha256 "e3f1eb038a447091d6ce98f912d20a3906455847f6d1e47964a330efb6fedab4"
    else
      url "https://github.com/h4-labs/casegraph/releases/download/v0.10.0/casegraph_0.10.0_linux_amd64"
      sha256 "d748c7d603a3c56621bd41e813abed4a10048653454fa1f52625acc8befe65cb"
    end
  end

  def install
    bin_name = Dir["casegraph_*"].first
    bin.install bin_name => "casegraph"
  end

  test do
    assert_match "0.10.0", shell_output("#{bin}/casegraph version")
  end
end
