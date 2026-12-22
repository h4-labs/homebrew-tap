class AsarCensus < Formula
  desc "Pure-Go Electron fuse wire and app.asar security auditor with SARIF 2.1.0 output"
  homepage "https://github.com/h4-labs/asar-census"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/asar-census/releases/download/v0.1.0/asar-census_v0.1.0_darwin_arm64"
      sha256 "257f5e3ef2a62ce288d99efdeb797ffb6adebfcf5e2856fe29bd995d515bd8cd"
    else
      url "https://github.com/h4-labs/asar-census/releases/download/v0.1.0/asar-census_v0.1.0_darwin_amd64"
      sha256 "284b289bfa723340f9f3887f9d3b7107161436e68a2f15257f899014308502d8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/asar-census/releases/download/v0.1.0/asar-census_v0.1.0_linux_arm64"
      sha256 "23c6cf1b3bb503f873f7c4df20eee5cafce79a7600d6e7a9e474d9ff4f8df6da"
    else
      url "https://github.com/h4-labs/asar-census/releases/download/v0.1.0/asar-census_v0.1.0_linux_amd64"
      sha256 "4e6ef1a22a83d9d90d686054710a65c1c1290237a34a398ee028e2bda790bdaf"
    end
  end

  def install
    bin_name = Dir["asar-census_*"].first
    bin.install bin_name => "asar-census"
  end

  test do
    assert_match "0.1.0", shell_output("#{bin}/asar-census version")
  end
end
