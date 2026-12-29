class Agenttap < Formula
  desc "Offline MCP config scanner and inline runtime security proxy"
  homepage "https://github.com/h4-labs/agenttap"
  version "0.11.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agenttap/releases/download/v0.11.0/agenttap_v0.11.0_darwin_arm64"
      sha256 "7c8cbf5bc257c202a10ce88c4b574996f68f3050df61f2343ffcebf4b36b8edd"
    else
      url "https://github.com/h4-labs/agenttap/releases/download/v0.11.0/agenttap_v0.11.0_darwin_amd64"
      sha256 "5d56230246a04e0dcfa0c199ddf9b0805f3b7e1851cc59a9bfe87e78bc436a55"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agenttap/releases/download/v0.11.0/agenttap_v0.11.0_linux_arm64"
      sha256 "0bd1e184844696b9a24ed4831da1e6ca587d8078f97639f85fc5e054adb98dd0"
    else
      url "https://github.com/h4-labs/agenttap/releases/download/v0.11.0/agenttap_v0.11.0_linux_amd64"
      sha256 "e7b6383644d91dab56e9b3d61532a32386e616985503974337285da89f09a66b"
    end
  end

  def install
    bin_name = Dir["agenttap_*"].first
    bin.install bin_name => "agenttap"
  end

  test do
    assert_match "0.11.0", shell_output("#{bin}/agenttap version")
  end
end
