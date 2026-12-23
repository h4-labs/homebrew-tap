class Casegraph < Formula
  desc "Pure-Go local dual-graph evidence workbench composing DFIR and audit CLIs over SQLite WAL"
  homepage "https://github.com/h4-labs/casegraph"
  version "0.7.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/casegraph/releases/download/v0.7.0/casegraph_0.7.0_darwin_arm64"
      sha256 "15218bc864ddf648657b54e83b184484b60ac3d8e3ee3be3bf014d16dfeb24a6"
    else
      url "https://github.com/h4-labs/casegraph/releases/download/v0.7.0/casegraph_0.7.0_darwin_amd64"
      sha256 "2f58add2e1d000fe2f5758a1989d91474d63a3c000ec8087504c138367a7380a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/casegraph/releases/download/v0.7.0/casegraph_0.7.0_linux_arm64"
      sha256 "024e53ed1b6b5f85fbfde12e3079b0f6549d107a5df2c0794ead82f24e0910ef"
    else
      url "https://github.com/h4-labs/casegraph/releases/download/v0.7.0/casegraph_0.7.0_linux_amd64"
      sha256 "5d878cec6b5c8b90756538ac17ff0b7e65e837a00f65cc489b3ac29b9877c254"
    end
  end

  def install
    bin_name = Dir["casegraph_*"].first
    bin.install bin_name => "casegraph"
  end

  test do
    assert_match "0.7.0", shell_output("#{bin}/casegraph version")
  end
end
