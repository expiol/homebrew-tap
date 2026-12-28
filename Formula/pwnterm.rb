class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "3.9.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.9.0/pwnterm-darwin-arm64"
      sha256 "1c8512d1f054d1e7e744bb6495dfa9fec01050b08f4ba9f2c892ae1f686645dc"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.9.0/pwnterm-darwin-amd64"
      sha256 "ec29a20c1fafc21f36555c333bacf3b98926171c11a45fdccff54c84d5cf153e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.9.0/pwnterm-linux-arm64"
      sha256 "eae770056da07148da7ac83c905b12b39a1298c087feb3a2223979e927c9caa5"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.9.0/pwnterm-linux-amd64"
      sha256 "79f6407ace5c54f5319675e9e754a11c15168afe40518e3f841d058557173a9c"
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
