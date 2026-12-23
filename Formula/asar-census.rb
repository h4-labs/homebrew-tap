class AsarCensus < Formula
  desc "Pure-Go Electron fuse wire and app.asar security auditor with SARIF 2.1.0 output"
  homepage "https://github.com/h4-labs/asar-census"
  version "0.2.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/asar-census/releases/download/v0.2.2/asar-census_v0.2.2_darwin_arm64"
      sha256 "114137c946620dc035ef8f64ee54b9ab46ffd9e9c362f88d8e1b9083e3e643ce"
    else
      url "https://github.com/h4-labs/asar-census/releases/download/v0.2.2/asar-census_v0.2.2_darwin_amd64"
      sha256 "02b7ee1e025c9c2c9b3dd10bd75d9b0e386c513df3d9a1b2a1b290c391e90921"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/asar-census/releases/download/v0.2.2/asar-census_v0.2.2_linux_arm64"
      sha256 "67386dad023b0e288607246e6b92e3a96f9b09fa3ff9f9ffec31af39a6488e20"
    else
      url "https://github.com/h4-labs/asar-census/releases/download/v0.2.2/asar-census_v0.2.2_linux_amd64"
      sha256 "3a816420afc4b67c5aa92bbdd7eefcaae355d11a8d8209f7db429b8bf0036dc8"
    end
  end

  def install
    bin_name = Dir["asar-census_*"].first
    bin.install bin_name => "asar-census"
  end

  test do
    assert_match "0.2.2", shell_output("#{bin}/asar-census version")
  end
end
