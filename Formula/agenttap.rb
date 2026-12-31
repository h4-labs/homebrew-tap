class Agenttap < Formula
  desc "Offline MCP config scanner and inline runtime security proxy"
  homepage "https://github.com/h4-labs/agenttap"
  version "0.12.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agenttap/releases/download/v0.12.1/agenttap_v0.12.1_darwin_arm64"
      sha256 "7764819c007d9958d6988042a7fe052bae3930e6f6ba8087086f594a60417cf4"
    else
      url "https://github.com/h4-labs/agenttap/releases/download/v0.12.1/agenttap_v0.12.1_darwin_amd64"
      sha256 "ca22f45def14cd44ee0161cfcbfeae1df8200f5b773f0102b5fa60052a632a2b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agenttap/releases/download/v0.12.1/agenttap_v0.12.1_linux_arm64"
      sha256 "f4e653dfe50aef1616b36fc800ced0979b5e47b74aa089c40386fb958e024e94"
    else
      url "https://github.com/h4-labs/agenttap/releases/download/v0.12.1/agenttap_v0.12.1_linux_amd64"
      sha256 "9f19b035c280834c24b478274e3bb0683cc77afdc35ac0b62660a6700c1a209d"
    end
  end

  def install
    bin_name = Dir["agenttap_*"].first
    bin.install bin_name => "agenttap"
  end

  test do
    assert_match "0.12.0", shell_output("#{bin}/agenttap version")
  end
end
