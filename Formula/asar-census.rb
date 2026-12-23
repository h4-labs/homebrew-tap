class AsarCensus < Formula
  desc "Pure-Go Electron fuse wire and app.asar security auditor with SARIF 2.1.0 output"
  homepage "https://github.com/h4-labs/asar-census"
  version "0.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/asar-census/releases/download/v0.2.1/asar-census_v0.2.1_darwin_arm64"
      sha256 "b9951cce4ec0308e3709ceacf2c4a723f46df554f896b3f91e5c95349b5b1847"
    else
      url "https://github.com/h4-labs/asar-census/releases/download/v0.2.1/asar-census_v0.2.1_darwin_amd64"
      sha256 "aadcc14d9883f3676fd8f0b8ab4af9ff039c0be44863673d20166ff73fc2a7c1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/asar-census/releases/download/v0.2.1/asar-census_v0.2.1_linux_arm64"
      sha256 "c2e595301a8f6f859cc60899e9ce0a83a029a51df8481f38d95a284a09784080"
    else
      url "https://github.com/h4-labs/asar-census/releases/download/v0.2.1/asar-census_v0.2.1_linux_amd64"
      sha256 "6946584726f9dfd899a88f294200272ef865f7164eb9a63e35ba2060e8f6f3a0"
    end
  end

  def install
    bin_name = Dir["asar-census_*"].first
    bin.install bin_name => "asar-census"
  end

  test do
    assert_match "0.2.1", shell_output("#{bin}/asar-census version")
  end
end
