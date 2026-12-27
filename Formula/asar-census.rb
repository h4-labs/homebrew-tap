class AsarCensus < Formula
  desc "Pure-Go Electron fuse wire and app.asar security auditor with SARIF 2.1.0 output"
  homepage "https://github.com/h4-labs/asar-census"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/asar-census/releases/download/v0.4.0/asar-census_v0.4.0_darwin_arm64"
      sha256 "9e0779059ee8120a52d359c59f6d9516e54e5448bf9434ddea44b7bf71c77bec"
    else
      url "https://github.com/h4-labs/asar-census/releases/download/v0.4.0/asar-census_v0.4.0_darwin_amd64"
      sha256 "fcc8db95acb175514da993da8b40f20a25c05b8419355ec0c4c7b56b0baadc65"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/asar-census/releases/download/v0.4.0/asar-census_v0.4.0_linux_arm64"
      sha256 "0a4e18fd249e8ff56f5a3e0e998262c2be4e4e6340e3d48022545e8cb9e24786"
    else
      url "https://github.com/h4-labs/asar-census/releases/download/v0.4.0/asar-census_v0.4.0_linux_amd64"
      sha256 "f613123ef08bb0df17c396399df6d3e6435adb7d930f7b887b620e254c96941f"
    end
  end

  def install
    bin_name = Dir["asar-census_*"].first
    bin.install bin_name => "asar-census"
  end

  test do
    assert_match "0.4.0", shell_output("#{bin}/asar-census version")
  end
end
