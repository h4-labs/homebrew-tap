class Agenttap < Formula
  desc "Offline MCP config scanner and inline runtime security proxy"
  homepage "https://github.com/h4-labs/agenttap"
  version "0.13.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agenttap/releases/download/v0.13.0/agenttap_v0.13.0_darwin_arm64"
      sha256 "8ed42af33664768c1854c1a14e2ae50b4e741777013f11813f419d363ea63ea0"
    else
      url "https://github.com/h4-labs/agenttap/releases/download/v0.13.0/agenttap_v0.13.0_darwin_amd64"
      sha256 "e49baf3b05c29c09cdef19165a42872ea6cb66ff1a784a2ef650270f920ecc1d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agenttap/releases/download/v0.13.0/agenttap_v0.13.0_linux_arm64"
      sha256 "5aa128b7fb261af69b681f8c2eb93d5c76331775127568d52538d6ac2f9ea9e6"
    else
      url "https://github.com/h4-labs/agenttap/releases/download/v0.13.0/agenttap_v0.13.0_linux_amd64"
      sha256 "c1401a626cbdf0c7e6b3e4361f0877dc49f2a6b2d6fb6cf8eaca04f935e0ce83"
    end
  end

  def install
    bin_name = Dir["agenttap_*"].first
    bin.install bin_name => "agenttap"
  end

  test do
    assert_match "0.12.0", shell_output("#{bin}/agenttap version")
  end
end
