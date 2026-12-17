class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "1.1.3"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v1.1.3/pwnterm-darwin-arm64"
      sha256 "c1fd46f811e1c9e98eeed5d9d116f7b824ef3014bd75b37533917b7980fff341"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v1.1.3/pwnterm-darwin-amd64"
      sha256 "5b3904ac8bb3777d23e9090502d49e9637d8781d5f04f0cb4398b2404e0f4476"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v1.1.3/pwnterm-linux-arm64"
      sha256 "ba1d8a608e9975eb9fd8ff6b0e36e9b52d3f0a162ea35077d5df3ebaa4414528"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v1.1.3/pwnterm-linux-amd64"
      sha256 "248ee49d32b27a633ba72804326f9e24c6826881690fa58b31018f54ea25fa69"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.intel? ? "amd64" : "arm64"
    bin.install "pwnterm-#{os}-#{arch}" => "pwnterm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pwnterm version")
  end
end
