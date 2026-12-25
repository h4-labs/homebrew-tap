class AsarCensus < Formula
  desc "Pure-Go Electron fuse wire and app.asar security auditor with SARIF 2.1.0 output"
  homepage "https://github.com/h4-labs/asar-census"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/asar-census/releases/download/v0.3.0/asar-census_v0.3.0_darwin_arm64"
      sha256 "38c0bee4c7ca55a3a7ed514848ecfd061188e6bd6089f20a61f0243ba8b4e4c5"
    else
      url "https://github.com/h4-labs/asar-census/releases/download/v0.3.0/asar-census_v0.3.0_darwin_amd64"
      sha256 "b456656ad1d0de309ddfee4a3ee4317f17ef75ec5f1dfec72146d282dffd3337"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/asar-census/releases/download/v0.3.0/asar-census_v0.3.0_linux_arm64"
      sha256 "23424ee6469e9302c3b3635797e6807fcc0519cd0e29cb0e59724dadd8c405b5"
    else
      url "https://github.com/h4-labs/asar-census/releases/download/v0.3.0/asar-census_v0.3.0_linux_amd64"
      sha256 "1e902eddd1f437c84358e5ab4b1b5e294a8ad4667a3adc7dc2b5703521a3c555"
    end
  end

  def install
    bin_name = Dir["asar-census_*"].first
    bin.install bin_name => "asar-census"
  end

  test do
    assert_match "0.3.0", shell_output("#{bin}/asar-census version")
  end
end
