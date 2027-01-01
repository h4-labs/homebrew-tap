class Agenttap < Formula
  desc "Offline MCP config scanner and inline runtime security proxy"
  homepage "https://github.com/h4-labs/agenttap"
  version "0.15.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agenttap/releases/download/v0.15.0/agenttap_v0.15.0_darwin_arm64"
      sha256 "4ad7f0b3d712abe5235a505966b32cc8482dd552f2cf1af705487eaeb0938fc8"
    else
      url "https://github.com/h4-labs/agenttap/releases/download/v0.15.0/agenttap_v0.15.0_darwin_amd64"
      sha256 "69c818ea2778ed591e8247506cab7d1017bc71864ad199640208579236cc7eee"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agenttap/releases/download/v0.15.0/agenttap_v0.15.0_linux_arm64"
      sha256 "b60b32d7db8411f9bdfec7d58f551b122d86d2930b2518d77c19212d132eba74"
    else
      url "https://github.com/h4-labs/agenttap/releases/download/v0.15.0/agenttap_v0.15.0_linux_amd64"
      sha256 "1082a11655ea98c3482f9fdb1ef05d7763e9003b38f24617354e908ae05a4aa6"
    end
  end

  def install
    bin_name = Dir["agenttap_*"].first
    bin.install bin_name => "agenttap"
  end

  test do
    assert_match "0.15.0", shell_output("#{bin}/agenttap version")
  end
end
