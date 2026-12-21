class Agenttap < Formula
  desc "Offline MCP config scanner and inline runtime security proxy"
  homepage "https://github.com/h4-labs/agenttap"
  version "0.7.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agenttap/releases/download/v0.7.0/agenttap_v0.7.0_darwin_arm64"
      sha256 "b196bcf57ed3c586323d5c2af25c47fc6c0ff31acf8297f32621670f5097704c"
    else
      url "https://github.com/h4-labs/agenttap/releases/download/v0.7.0/agenttap_v0.7.0_darwin_amd64"
      sha256 "78f574e32c24976fd214fa6143af5eeffe204e2ebc555e88a20e9612fc1db06d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agenttap/releases/download/v0.7.0/agenttap_v0.7.0_linux_arm64"
      sha256 "ac1088ca89915852b4248d287af70fc3edcfc21653c00ccfd59932e96d724a8c"
    else
      url "https://github.com/h4-labs/agenttap/releases/download/v0.7.0/agenttap_v0.7.0_linux_amd64"
      sha256 "079e40ac3b893e7c2e751f3f4d452b9e1aeb33d58d3c592283b675c2db2b21ef"
    end
  end

  def install
    bin_name = Dir["agenttap_*"].first
    bin.install bin_name => "agenttap"
  end

  test do
    assert_match "0.7.0", shell_output("#{bin}/agenttap version")
  end
end
