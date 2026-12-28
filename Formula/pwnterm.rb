class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "3.9.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.9.1/pwnterm-darwin-arm64"
      sha256 "c3057657adca72dfd688945da859ecace285aef41639da78563e7ec7fd75b9a9"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.9.1/pwnterm-darwin-amd64"
      sha256 "e339c6a09b57eede39ac23a71aa1d37c0d5af93ec86e6c003ad09259eee35c0b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.9.1/pwnterm-linux-arm64"
      sha256 "9ca7063ae2953304c28edffdf519369bf13823ae53ccd3eeeb1414f14737116f"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.9.1/pwnterm-linux-amd64"
      sha256 "13da4de0b481c20b57b67fe7daaae552f5f97ac13b20f2c786cb92ae297a2606"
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
