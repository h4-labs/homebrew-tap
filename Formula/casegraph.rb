class Casegraph < Formula
  desc "Pure-Go local dual-graph evidence workbench composing DFIR and audit CLIs over SQLite WAL"
  homepage "https://github.com/h4-labs/casegraph"
  version "0.8.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/casegraph/releases/download/v0.8.1/casegraph_0.8.1_darwin_arm64"
      sha256 "d86efe6fa423de51b4e32ae0b8edae12813d14c6f12ecfd5a9f6b6aa63d714fa"
    else
      url "https://github.com/h4-labs/casegraph/releases/download/v0.8.1/casegraph_0.8.1_darwin_amd64"
      sha256 "f5b8e31f83f1e16adf9d7e0aabd778bfb48ef3d96e55391dddadf4cd936051bf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/casegraph/releases/download/v0.8.1/casegraph_0.8.1_linux_arm64"
      sha256 "4c2db593336ea134d211bc6bd4ea5f195ac25a4ac820764bc965ee171d48ce25"
    else
      url "https://github.com/h4-labs/casegraph/releases/download/v0.8.1/casegraph_0.8.1_linux_amd64"
      sha256 "a51f7b58d3257a92cfdf5913385c20611d58fa03fef75f7ef53de03aabad6f50"
    end
  end

  def install
    bin_name = Dir["casegraph_*"].first
    bin.install bin_name => "casegraph"
  end

  test do
    assert_match "0.8.1", shell_output("#{bin}/casegraph version")
  end
end
