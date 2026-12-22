class AsarCensus < Formula
  desc "Pure-Go Electron fuse wire and app.asar security auditor with SARIF 2.1.0 output"
  homepage "https://github.com/h4-labs/asar-census"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/asar-census/releases/download/v0.2.0/asar-census_v0.2.0_darwin_arm64"
      sha256 "29b5517d9b9023959a9a4366474b734c48ec5832553ba5dc194e433814e1788c"
    else
      url "https://github.com/h4-labs/asar-census/releases/download/v0.2.0/asar-census_v0.2.0_darwin_amd64"
      sha256 "87fb644ea5fd7690948f42d01377d91eab45a911ade90844e73fc79748989c80"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/asar-census/releases/download/v0.2.0/asar-census_v0.2.0_linux_arm64"
      sha256 "ce9e949792e72a5eab9cf44f097541884db87cddc6dd27f5cfc44da897742adb"
    else
      url "https://github.com/h4-labs/asar-census/releases/download/v0.2.0/asar-census_v0.2.0_linux_amd64"
      sha256 "232d9f31121f20e23b90c19858978c1528d48787e028347728a1b2aa75d196d2"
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
