class Bpfguard < Formula
  desc "Zero-kernel static eBPF ELF & BTF capability auditor, rootkit kill-chain detector, and bpflock.json drift gate"
  homepage "https://github.com/h4-labs/bpfguard"
  version "0.1.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bpfguard/releases/download/v0.1.0/bpfguard-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ae03ebd23365a21848eae0f60b156a51c4900c45aa535585634fe133491fd8fc"
    end
  end

  def install
    bin.install "bpfguard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bpfguard --version")
  end
end
