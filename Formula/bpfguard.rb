class Bpfguard < Formula
  desc "Zero-kernel static eBPF ELF & BTF capability auditor, rootkit kill-chain detector, and bpflock.json drift gate"
  homepage "https://github.com/h4-labs/bpfguard"
  version "0.1.1"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bpfguard/releases/download/v0.1.1/bpfguard-v0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f0ea61af5bd4083709b969518d98d6d30237e97974cfdf9528da338fbda0ed98"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bpfguard/releases/download/v0.1.1/bpfguard-v0.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5635edf427bcbd4a27226c08139f819e0392ab74a8241a2ad52677337142a077"
    end
  end

  def install
    bin.install "bpfguard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bpfguard --version")
  end
end
