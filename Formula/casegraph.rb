class Casegraph < Formula
  desc "Pure-Go local dual-graph evidence workbench composing DFIR and audit CLIs over SQLite WAL"
  homepage "https://github.com/h4-labs/casegraph"
  version "0.8.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/casegraph/releases/download/v0.8.2/casegraph_0.8.2_darwin_arm64"
      sha256 "1590fa649d4aef6b8a542d43241953edaa76266b4361f643867a52b9fa808240"
    else
      url "https://github.com/h4-labs/casegraph/releases/download/v0.8.2/casegraph_0.8.2_darwin_amd64"
      sha256 "ea434d0872441fd8841a81dbecaacccc35c4574b08041e6843b6b175f8699b4f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/casegraph/releases/download/v0.8.2/casegraph_0.8.2_linux_arm64"
      sha256 "434d15139de1ee3ae94fdbbc2923d6ebc814450aabab324204dcc26420e84627"
    else
      url "https://github.com/h4-labs/casegraph/releases/download/v0.8.2/casegraph_0.8.2_linux_amd64"
      sha256 "714d97807f6a610b59fd3f35f2ebaf781a06be7fe8bc2aac87dadf7f8b51a2f3"
    end
  end

  def install
    bin_name = Dir["casegraph_*"].first
    bin.install bin_name => "casegraph"
  end

  test do
    assert_match "0.8.2", shell_output("#{bin}/casegraph version")
  end
end
