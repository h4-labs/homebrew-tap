class Casegraph < Formula
  desc "Pure-Go local dual-graph evidence workbench composing DFIR and audit CLIs over SQLite WAL"
  homepage "https://github.com/h4-labs/casegraph"
  version "0.15.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/casegraph/releases/download/v0.15.0/casegraph_0.15.0_darwin_arm64"
      sha256 "6878c105a31d9f889a0e531be701d3a81a6738fab703885efea1a069c3c23736"
    else
      url "https://github.com/h4-labs/casegraph/releases/download/v0.15.0/casegraph_0.15.0_darwin_amd64"
      sha256 "764674053b20a69be08ce1ff017d9dbbcd6c4c88fe50da9be076179d04299956"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/casegraph/releases/download/v0.15.0/casegraph_0.15.0_linux_arm64"
      sha256 "74255b006d81a326e33c42adf60c2b6ffb4f8fea71c266328b3cd080939d806f"
    else
      url "https://github.com/h4-labs/casegraph/releases/download/v0.15.0/casegraph_0.15.0_linux_amd64"
      sha256 "4b6ce069df034898090b5edf2fc7abee37b0a0f5b2cc3b922d7121ec16c24a22"
    end
  end

  def install
    bin_name = Dir["casegraph_*"].first
    bin.install bin_name => "casegraph"
  end

  test do
    assert_match "0.15.0", shell_output("#{bin}/casegraph version")
  end
end
