class Casegraph < Formula
  desc "Pure-Go local dual-graph evidence workbench composing DFIR and audit CLIs over SQLite WAL"
  homepage "https://github.com/h4-labs/casegraph"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/casegraph/releases/download/v0.1.0/casegraph_0.1.0_darwin_arm64"
      sha256 "e87f621cb1676a3ba5a55a94c5d79a2a53d295759a6620a633b66e2a4e8cc169"
    else
      url "https://github.com/h4-labs/casegraph/releases/download/v0.1.0/casegraph_0.1.0_darwin_amd64"
      sha256 "96d48acc46a6ceae6f5a463c897be166df54476a83515f7b6a938c2c84e997b0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/casegraph/releases/download/v0.1.0/casegraph_0.1.0_linux_arm64"
      sha256 "0c09b9f0ceb4d6dac753ac7bc412eafcbd1c52942b18587b34c6070e5e4f1fcb"
    else
      url "https://github.com/h4-labs/casegraph/releases/download/v0.1.0/casegraph_0.1.0_linux_amd64"
      sha256 "4b8e943168f13389aad9997c0597431d9ddc8267c1a7626e09b8be414c0e1edb"
    end
  end

  def install
    bin_name = Dir["casegraph_*"].first
    bin.install bin_name => "casegraph"
  end

  test do
    assert_match "0.1.0", shell_output("#{bin}/casegraph version")
  end
end
