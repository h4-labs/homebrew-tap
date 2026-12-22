class Agentir < Formula
  desc "Offline DFIR collector and SQLite/WAL carver for AI coding agents"
  homepage "https://github.com/h4-labs/agentir"
  version "0.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agentir/releases/download/v0.6.0/agentir_v0.6.0_darwin_arm64"
      sha256 "fcabb7fcdedc3e94897e1f5e3b383b361f690681039c27ae9145774be78098a9"
    else
      url "https://github.com/h4-labs/agentir/releases/download/v0.6.0/agentir_v0.6.0_darwin_amd64"
      sha256 "72e81e4de07c0a602b998e35ecc20db68af2ba59aeae1f104fa38b273ef54894"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agentir/releases/download/v0.6.0/agentir_v0.6.0_linux_arm64"
      sha256 "18ee9573f59e15674abd41473489ff7bedcfb318792d2f81c1bce502e6a5a105"
    else
      url "https://github.com/h4-labs/agentir/releases/download/v0.6.0/agentir_v0.6.0_linux_amd64"
      sha256 "895bf4d1250ebdc1688fc9d3eaed9e946284762ab1ddaa622c59828f0c4275e7"
    end
  end

  def install
    bin_name = Dir["agentir_*"].first
    bin.install bin_name => "agentir"
  end

  test do
    assert_match "0.6.0", shell_output("#{bin}/agentir version")
  end
end
