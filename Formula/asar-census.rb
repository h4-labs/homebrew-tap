class AsarCensus < Formula
  desc "Pure-Go Electron fuse wire and app.asar security auditor with SARIF 2.1.0 output"
  homepage "https://github.com/h4-labs/asar-census"
  version "0.2.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/asar-census/releases/download/v0.2.4/asar-census_v0.2.4_darwin_arm64"
      sha256 "a98651c2c3961d457bcf38c689a38effa73aaa7ba73c2e4c64f93943e7fd051e"
    else
      url "https://github.com/h4-labs/asar-census/releases/download/v0.2.4/asar-census_v0.2.4_darwin_amd64"
      sha256 "bacdbbf40432d443c1711f869e49d06e9b120b34ab345767443b0e451f64aab6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/asar-census/releases/download/v0.2.4/asar-census_v0.2.4_linux_arm64"
      sha256 "c82acbb0295de95d1393a20b224e7117366a66d63cf4762122813e12449a42c0"
    else
      url "https://github.com/h4-labs/asar-census/releases/download/v0.2.4/asar-census_v0.2.4_linux_amd64"
      sha256 "192e6fcee94d020c162011d558e1d7fa6f73c18dda42d2d5ed730c039481a2ea"
    end
  end

  def install
    bin_name = Dir["asar-census_*"].first
    bin.install bin_name => "asar-census"
  end

  test do
    assert_match "0.2.4", shell_output("#{bin}/asar-census version")
  end
end
