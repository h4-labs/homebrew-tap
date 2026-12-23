class Casegraph < Formula
  desc "Pure-Go local dual-graph evidence workbench composing DFIR and audit CLIs over SQLite WAL"
  homepage "https://github.com/h4-labs/casegraph"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/casegraph/releases/download/v0.4.0/casegraph_0.4.0_darwin_arm64"
      sha256 "9747b48121e444ce947c308466ca437ed4f2800075ad02dfed4d23568578473d"
    else
      url "https://github.com/h4-labs/casegraph/releases/download/v0.4.0/casegraph_0.4.0_darwin_amd64"
      sha256 "46259c3e185ab8ae8489eb17101fc205fd1d02af120b6ba5181d34790e5d1e42"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/casegraph/releases/download/v0.4.0/casegraph_0.4.0_linux_arm64"
      sha256 "771d2a2c0ede50ce8f234716def5d23244308c10e17ee7361bdd6f880dab4eb2"
    else
      url "https://github.com/h4-labs/casegraph/releases/download/v0.4.0/casegraph_0.4.0_linux_amd64"
      sha256 "14b6491185dfdce4744e74c1072d5414d353a59bdaed0d182f49d55dbcbb9ce5"
    end
  end

  def install
    bin_name = Dir["casegraph_*"].first
    bin.install bin_name => "casegraph"
  end

  test do
    assert_match "0.4.0", shell_output("#{bin}/casegraph version")
  end
end
