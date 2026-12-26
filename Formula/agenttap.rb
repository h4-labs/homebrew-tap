class Agenttap < Formula
  desc "Offline MCP config scanner and inline runtime security proxy"
  homepage "https://github.com/h4-labs/agenttap"
  version "0.9.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agenttap/releases/download/v0.9.0/agenttap_v0.9.0_darwin_arm64"
      sha256 "e85701cc07c3d9c72493439eacf0ddaca222471e8dabc9241a4c59dcaabe6b3"
    else
      url "https://github.com/h4-labs/agenttap/releases/download/v0.9.0/agenttap_v0.9.0_darwin_amd64"
      sha256 "5d0851a471f85ac53f3efd03e3dc78a9c44c874263f043c68ab3279c77e1a405"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agenttap/releases/download/v0.9.0/agenttap_v0.9.0_linux_arm64"
      sha256 "efb9d2f4632fef70f369955cb716ad9a02c128368393182e6b982f1f585fc8b1"
    else
      url "https://github.com/h4-labs/agenttap/releases/download/v0.9.0/agenttap_v0.9.0_linux_amd64"
      sha256 "b7e1332e29099ee043c401c998b55a3c0da3ba13398e6646e4bb499b4e9f9b0f"
    end
  end

  def install
    bin_name = Dir["agenttap_*"].first
    bin.install bin_name => "agenttap"
  end

  test do
    assert_match "0.9.0", shell_output("#{bin}/agenttap version")
  end
end
