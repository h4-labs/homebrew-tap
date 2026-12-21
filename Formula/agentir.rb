class Agentir < Formula
  desc "Offline DFIR collector and SQLite/WAL carver for AI coding agents"
  homepage "https://github.com/h4-labs/agentir"
  version "0.5.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agentir/releases/download/v0.5.2/agentir_v0.5.2_darwin_arm64"
      sha256 "03cfa0a85b2000af693d05d4a8fc2efb987b3438134d4b608c031807e4d3534f"
    else
      url "https://github.com/h4-labs/agentir/releases/download/v0.5.2/agentir_v0.5.2_darwin_amd64"
      sha256 "0dd8cc5c5ba54b95b4450742a20a26b3f2e6e4e0ae6dcd820e4aab3b09898511"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agentir/releases/download/v0.5.2/agentir_v0.5.2_linux_arm64"
      sha256 "ccb185189b14ff16a784ad0d6cd077139473df93990c044019f1ea06fc62e65a"
    else
      url "https://github.com/h4-labs/agentir/releases/download/v0.5.2/agentir_v0.5.2_linux_amd64"
      sha256 "b90e6a3d84478fefa4cb4c98d1684f8048d1d8436bdd38b0c2ec5be62c1b7960"
    end
  end

  def install
    bin_name = Dir["agentir_*"].first
    bin.install bin_name => "agentir"
  end

  test do
    assert_match "0.5.1", shell_output("#{bin}/agentir version")
  end
end
