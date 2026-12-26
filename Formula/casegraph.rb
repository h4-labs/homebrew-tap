class Casegraph < Formula
  desc "Pure-Go local dual-graph evidence workbench composing DFIR and audit CLIs over SQLite WAL"
  homepage "https://github.com/h4-labs/casegraph"
  version "0.11.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/casegraph/releases/download/v0.11.0/casegraph_0.11.0_darwin_arm64"
      sha256 "ca2f4d66a48635cf90dd8ec22831061c25914490bebd9e6a72937b309f2c77e0"
    else
      url "https://github.com/h4-labs/casegraph/releases/download/v0.11.0/casegraph_0.11.0_darwin_amd64"
      sha256 "e3c1b618973ba56dfbcff119548414433cbe33ab37d6c21208228a8a920b0244"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/casegraph/releases/download/v0.11.0/casegraph_0.11.0_linux_arm64"
      sha256 "ce2fb8b2180a546887ece7942c82df477f94ac0dc5e1ce5522c0a21c3a329cb7"
    else
      url "https://github.com/h4-labs/casegraph/releases/download/v0.11.0/casegraph_0.11.0_linux_amd64"
      sha256 "a11700c5a74e32e554ff96aa0e395a23b01d6802ad301676d964534f7d598221"
    end
  end

  def install
    bin_name = Dir["casegraph_*"].first
    bin.install bin_name => "casegraph"
  end

  test do
    assert_match "0.11.0", shell_output("#{bin}/casegraph version")
  end
end
