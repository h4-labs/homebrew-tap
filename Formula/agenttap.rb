class Agenttap < Formula
  desc "Offline MCP config scanner and inline runtime security proxy"
  homepage "https://github.com/h4-labs/agenttap"
  version "0.12.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agenttap/releases/download/v0.12.0/agenttap_v0.12.0_darwin_arm64"
      sha256 "e37ad664a1d7ea1679eca6bcd83b623802dd73dfb2553a3809f8030dd13c64bf"
    else
      url "https://github.com/h4-labs/agenttap/releases/download/v0.12.0/agenttap_v0.12.0_darwin_amd64"
      sha256 "ca83c1b26380770c60b1ba6dc19c6931643368aa89be5529449d494bb3e66e01"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agenttap/releases/download/v0.12.0/agenttap_v0.12.0_linux_arm64"
      sha256 "f866f448f7970dbdb2bbfc654c222f1bf9bc641282ff9657ffc04916fd713c4a"
    else
      url "https://github.com/h4-labs/agenttap/releases/download/v0.12.0/agenttap_v0.12.0_linux_amd64"
      sha256 "5878da4ba32327d1cb375da825cc9c9f462473e1fe56cb9e9e5aa64e6706c27b"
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
