class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with picker pages, fallback, retry and MCP"
  homepage "https://pwnterm.sh"
  version "1.0.3"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v1.0.3/pwnterm-darwin-arm64"
      sha256 "d1d0ea854c14ec2c04d8ad3cc62d133a480bb72e7b7b038a9788781961a30f98"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v1.0.3/pwnterm-darwin-amd64"
      sha256 "a4c1e1c4756565a5a4460dae91fa0fc3f61698bbf7c522c66eb25ca10acee08b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v1.0.3/pwnterm-linux-arm64"
      sha256 "d8a7002f74722639af523c28c018114fc5eedce875e018312502f95414541008"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v1.0.3/pwnterm-linux-amd64"
      sha256 "c47eb27cc5ce7fb3363330855023f8b1e8c82c646b9313520caa08f4bffa6ea3"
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
