class Casegraph < Formula
  desc "Pure-Go local dual-graph evidence workbench composing DFIR and audit CLIs over SQLite WAL"
  homepage "https://github.com/h4-labs/casegraph"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/casegraph/releases/download/v0.2.0/casegraph_0.2.0_darwin_arm64"
      sha256 "a8a2ad24be307f2bd5ac338642ba6ebdbe5dd58c9764eef262efe947495a1bdf"
    else
      url "https://github.com/h4-labs/casegraph/releases/download/v0.2.0/casegraph_0.2.0_darwin_amd64"
      sha256 "3e464ce470e835e640361c8918df6551f360fd4386a0bdb216f5f32206fdacdf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/casegraph/releases/download/v0.2.0/casegraph_0.2.0_linux_arm64"
      sha256 "1a1660c09537cd478f7d2b53d60129423bc8d974b0fa6641133dc1a67dd7a66b"
    else
      url "https://github.com/h4-labs/casegraph/releases/download/v0.2.0/casegraph_0.2.0_linux_amd64"
      sha256 "29ec5603e392ed7bf1a1343ddefe40fd678ebb5d4939365e381e613afc740e5a"
    end
  end

  def install
    bin_name = Dir["casegraph_*"].first
    bin.install bin_name => "casegraph"
  end

  test do
    assert_match "0.2.0", shell_output("#{bin}/casegraph version")
  end
end
