class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "1.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v1.2.1/pwnterm-darwin-arm64"
      sha256 "4a354a630af668625daec99195266ae71f4b0b4c92b1454c9a54dd9f627872f7"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v1.2.1/pwnterm-darwin-amd64"
      sha256 "974b92c971aed7f8e4230c6edf1134760dac42c4fe78b5268b96881154a8253d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v1.2.1/pwnterm-linux-arm64"
      sha256 "94115e345974144aa98e1e70bfff22a671fa33d254bdb636101064ffb8f926f3"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v1.2.1/pwnterm-linux-amd64"
      sha256 "a4dadd762ac6eb326c16741ca1e98a250188ef179370fcc11de2e594f2b2fed7"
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
