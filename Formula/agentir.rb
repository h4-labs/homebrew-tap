class Agentir < Formula
  desc "Offline DFIR collector and SQLite/WAL carver for AI coding agents"
  homepage "https://github.com/h4-labs/agentir"
  version "0.7.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agentir/releases/download/v0.7.0/agentir_v0.7.0_darwin_arm64"
      sha256 "f319367aa8ac8ce73e17d55bad84bfff1d826a69771fddc6aa9381684750e9c0"
    else
      url "https://github.com/h4-labs/agentir/releases/download/v0.7.0/agentir_v0.7.0_darwin_amd64"
      sha256 "69b138b3151f2cc2040df425914675a740fb111f70dede93e6187dee8afb7f43"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agentir/releases/download/v0.7.0/agentir_v0.7.0_linux_arm64"
      sha256 "f208e66647638f9d7f6a0dfcc8de6ef268ec01bb8313031c17022abcff15acf7"
    else
      url "https://github.com/h4-labs/agentir/releases/download/v0.7.0/agentir_v0.7.0_linux_amd64"
      sha256 "b92f38068a4315e6ae5dd840ec0df4d522a93b380391c8009730850b95b7dc0a"
    end
  end

  def install
    bin_name = Dir["agentir_*"].first
    bin.install bin_name => "agentir"
  end

  test do
    assert_match "0.7.0", shell_output("#{bin}/agentir version")
  end
end
