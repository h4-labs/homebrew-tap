class AsarCensus < Formula
  desc "Pure-Go Electron fuse wire and app.asar security auditor with SARIF 2.1.0 output"
  homepage "https://github.com/h4-labs/asar-census"
  version "0.2.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/asar-census/releases/download/v0.2.3/asar-census_v0.2.3_darwin_arm64"
      sha256 "5f4af2c2e04a4b6cfe33f78e6e53fddb2ed8c5d69534428c0959f074987e3752"
    else
      url "https://github.com/h4-labs/asar-census/releases/download/v0.2.3/asar-census_v0.2.3_darwin_amd64"
      sha256 "3292ae964f36f6022e45cf59b6185949444f69c024c512aeb32f6e84f317aaaf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/asar-census/releases/download/v0.2.3/asar-census_v0.2.3_linux_arm64"
      sha256 "4e2cfbe9dda7523a1cd8eac2f8f00684275f9506a790cd8d9de74534c38f9aaa"
    else
      url "https://github.com/h4-labs/asar-census/releases/download/v0.2.3/asar-census_v0.2.3_linux_amd64"
      sha256 "0f85ec6f8fcd3e5de78dbcb1cd7a34aaa9c0434bf82fabde3227e16ee199a732"
    end
  end

  def install
    bin_name = Dir["asar-census_*"].first
    bin.install bin_name => "asar-census"
  end

  test do
    assert_match "0.2.3", shell_output("#{bin}/asar-census version")
  end
end
