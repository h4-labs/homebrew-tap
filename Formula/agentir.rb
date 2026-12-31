class Agentir < Formula
  desc "Offline DFIR collector and SQLite/WAL carver for AI coding agents"
  homepage "https://github.com/h4-labs/agentir"
  version "0.12.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agentir/releases/download/v0.12.0/agentir_v0.12.0_darwin_arm64"
      sha256 "f65e4463f9929c2bba5184ea64ed27f0ba8837c2d43ee7d64815f93c68091ccf"
    else
      url "https://github.com/h4-labs/agentir/releases/download/v0.12.0/agentir_v0.12.0_darwin_amd64"
      sha256 "8b2e9b33c40a2757fb25323c67460a2a338e0e7fa94b310271a5e09dc03f6657"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agentir/releases/download/v0.12.0/agentir_v0.12.0_linux_arm64"
      sha256 "21cc1b8b295e0a12b8d900d426af6df41f842b9898dcf5a102cb6dac46891dde"
    else
      url "https://github.com/h4-labs/agentir/releases/download/v0.12.0/agentir_v0.12.0_linux_amd64"
      sha256 "e8faa4826154f4e3ee36b1b55a3f5308c960321dc9d74e51a6eeaf6befe19a03"
    end
  end

  def install
    bin_name = Dir["agentir_*"].first
    bin.install bin_name => "agentir"
  end

  test do
    assert_match "0.12.0", shell_output("#{bin}/agentir version")
  end
end
