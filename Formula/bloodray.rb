class Bloodray < Formula
  desc "Zero-authority offline reverse-engineering workbench, triple-ISA emulator, and structured decompiler in pure Blood"
  homepage "https://github.com/h4-labs/bloodray"
  version "8.0.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodray/releases/download/v8.0.0/bloodray-v8.0.0-linux-x86_64.tar.gz"
      sha256 "aef3b8cce273e407d3f239c70005212ecf3c1eb538590a377cdc6a4675d38de0"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodray/releases/download/v8.0.0/bloodray-v8.0.0-linux-arm64.tar.gz"
      sha256 "f474f34231dee8f8ef171fbfe4ee42e56ddb54818597aa33b6606f05e1c58644"
    end
  end

  def install
    bin.install "bloodray"
  end

  test do
    assert_match "8.0.0", shell_output("#{bin}/bloodray version")
  end
end
