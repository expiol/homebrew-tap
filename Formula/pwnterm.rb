class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "3.16.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.16.0/pwnterm-darwin-arm64"
      sha256 "222cd3eb722d8db376be96b043ba89e35f56b2fbb73c9966a1b1f7f016a75d3c"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.16.0/pwnterm-darwin-amd64"
      sha256 "8b6ab01cacd560384f860e1ca6a128ccd34cfd07b3c984d1895fb3b2b47053dd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.16.0/pwnterm-linux-arm64"
      sha256 "34ae0d10d1231da7716cf8666dbe44d2db730f231d689d25cdae016b6cc9f33f"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.16.0/pwnterm-linux-amd64"
      sha256 "773b0aec9a01a70c5e585191e5e5b39fe3dbcdc68633711ff48a5ea951e0ed2f"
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
