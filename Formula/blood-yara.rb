class BloodYara < Formula
  desc "Zero-authority YARA-subset scanner, bounded hex/Thompson-NFA engine, entropy triage, MITRE ATT&CK tags, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-yara"
  version "0.3.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-yara/releases/download/v0.3.0/blood-yara-v0.3.0-linux-x86_64.tar.gz"
      sha256 "b08a507bb8109458ded7866fce7279660c1a7ad39856670b31cb988738d0cc4d"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-yara/releases/download/v0.3.0/blood-yara-v0.3.0-linux-arm64.tar.gz"
      sha256 "2c9b860f39daf376fbebc7e81374ffb495544df61f208295e12bf0865e010639"
    end
  end

  def install
    bin.install "blood-yara"
  end

  test do
    assert_match "0.3.0", shell_output("#{bin}/blood-yara version")
  end
end
