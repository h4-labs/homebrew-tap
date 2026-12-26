class Casegraph < Formula
  desc "Pure-Go local dual-graph evidence workbench composing DFIR and audit CLIs over SQLite WAL"
  homepage "https://github.com/h4-labs/casegraph"
  version "0.14.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/casegraph/releases/download/v0.14.0/casegraph_0.14.0_darwin_arm64"
      sha256 "ef4492d35897aa2bc7096136fc395fdc8e1e8779fa37ba6f4db9d4d529075f4a"
    else
      url "https://github.com/h4-labs/casegraph/releases/download/v0.14.0/casegraph_0.14.0_darwin_amd64"
      sha256 "3782185def33e74e050035da48b50cb7ce4d4b0cb51a738d12ce46c1d429b651"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/casegraph/releases/download/v0.14.0/casegraph_0.14.0_linux_arm64"
      sha256 "a703e92e300895422739c8ca34c4f1be94b4e33bd3faed2df4428145bc36495e"
    else
      url "https://github.com/h4-labs/casegraph/releases/download/v0.14.0/casegraph_0.14.0_linux_amd64"
      sha256 "47f0563ddd1a274db01c3c13acf393c8c1f6bddb3c8ee86dbaa969e32e4286af"
    end
  end

  def install
    bin_name = Dir["casegraph_*"].first
    bin.install bin_name => "casegraph"
  end

  test do
    assert_match "0.14.0", shell_output("#{bin}/casegraph version")
  end
end
