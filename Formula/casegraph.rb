class Casegraph < Formula
  desc "Pure-Go local dual-graph evidence workbench composing DFIR and audit CLIs over SQLite WAL"
  homepage "https://github.com/h4-labs/casegraph"
  version "0.12.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/casegraph/releases/download/v0.12.0/casegraph_0.12.0_darwin_arm64"
      sha256 "bcd3e239af833b20f14520175b7514a697478680c980d80228f10873fa79cba3"
    else
      url "https://github.com/h4-labs/casegraph/releases/download/v0.12.0/casegraph_0.12.0_darwin_amd64"
      sha256 "1809fa6d851973b6bc07dffe022701e0b758eff421980f47dc7bd7432641f7c2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/casegraph/releases/download/v0.12.0/casegraph_0.12.0_linux_arm64"
      sha256 "da1f13b9af3722bcef12016107a0fc514907831ba64412619dc261d008fca2d4"
    else
      url "https://github.com/h4-labs/casegraph/releases/download/v0.12.0/casegraph_0.12.0_linux_amd64"
      sha256 "b01a5a88d1d3629e769e4dbbe438586a7c120a103c0f7476ca7ee5043a0ce66a"
    end
  end

  def install
    bin_name = Dir["casegraph_*"].first
    bin.install bin_name => "casegraph"
  end

  test do
    assert_match "0.12.0", shell_output("#{bin}/casegraph version")
  end
end
