class Casegraph < Formula
  desc "Pure-Go local dual-graph evidence workbench composing DFIR and audit CLIs over SQLite WAL"
  homepage "https://github.com/h4-labs/casegraph"
  version "0.13.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/casegraph/releases/download/v0.13.0/casegraph_0.13.0_darwin_arm64"
      sha256 "3dfa5952a776461497c5d62431f771740476c7683d6778de029b9830f1636f4a"
    else
      url "https://github.com/h4-labs/casegraph/releases/download/v0.13.0/casegraph_0.13.0_darwin_amd64"
      sha256 "a2e0bcf5daab6fbc072f00fcbca9a1971f41b9706c7580359d8117fcdfde3af3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/casegraph/releases/download/v0.13.0/casegraph_0.13.0_linux_arm64"
      sha256 "42fb32934b65536bb8942bfa6552b77099e1b5a69fa0ad0b2b7631d4a6bff664"
    else
      url "https://github.com/h4-labs/casegraph/releases/download/v0.13.0/casegraph_0.13.0_linux_amd64"
      sha256 "174431e64880c53e49af6ac557bc42376ca0a409e0effec12dfbfba5f20f06c5"
    end
  end

  def install
    bin_name = Dir["casegraph_*"].first
    bin.install bin_name => "casegraph"
  end

  test do
    assert_match "0.13.0", shell_output("#{bin}/casegraph version")
  end
end
