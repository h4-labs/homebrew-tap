class Agenttap < Formula
  desc "Offline MCP config scanner and inline runtime security proxy"
  homepage "https://github.com/h4-labs/agenttap"
  version "0.14.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agenttap/releases/download/v0.14.0/agenttap_v0.14.0_darwin_arm64"
      sha256 "bd3ab9565168d75acbeb19b20cb68eae6353784706a804955e12b22a514c9aa3"
    else
      url "https://github.com/h4-labs/agenttap/releases/download/v0.14.0/agenttap_v0.14.0_darwin_amd64"
      sha256 "794519198ba8ef1728b0f42cfb0cad1bdbedee8ba714268ee721ec2cdbac3f9b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agenttap/releases/download/v0.14.0/agenttap_v0.14.0_linux_arm64"
      sha256 "9335fbdb1b934638beeb4d45a4a1da4fa8717d3674581a6ba859adfeb3fda5a3"
    else
      url "https://github.com/h4-labs/agenttap/releases/download/v0.14.0/agenttap_v0.14.0_linux_amd64"
      sha256 "a65d11adfbe1ce7540d7936ed55c564c6f36a5a81bf55b841eec7297bb2429f5"
    end
  end

  def install
    bin_name = Dir["agenttap_*"].first
    bin.install bin_name => "agenttap"
  end

  test do
    assert_match "0.14.0", shell_output("#{bin}/agenttap version")
  end
end
