class Refract < Formula
  desc "Single-binary HTTP/HTTPS MITM proxy, RBAC differential verifier, concurrency lab, Web Console, and MCP server"
  homepage "https://h4-labs.github.io/refract/"
  version "1.0.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/refract/releases/download/v1.0.0/refract-v1.0.0-darwin-arm64.tar.gz"
      sha256 "823597501f853e956684a2d6bc084da6480303603ad2da485a95f551c5942430"
    else
      url "https://github.com/h4-labs/refract/releases/download/v1.0.0/refract-v1.0.0-darwin-amd64.tar.gz"
      sha256 "49ca347cf6235636963baa57df59f386f811b095d9d105800b915b9149a51f9d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/refract/releases/download/v1.0.0/refract-v1.0.0-linux-arm64.tar.gz"
      sha256 "f6620c21349d510218cdb6c145bf89eb790ec3bf593c48f1c92d9013673f3957"
    else
      url "https://github.com/h4-labs/refract/releases/download/v1.0.0/refract-v1.0.0-linux-amd64.tar.gz"
      sha256 "6e005e7e2ea5b6d8298ab21e08384e3fb5a26aad1576d8a32b780f0f62489612"
    end
  end

  def install
    bin.install "refract"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/refract version")
  end
end
