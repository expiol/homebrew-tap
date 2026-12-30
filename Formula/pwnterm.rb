class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "3.11.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.11.1/pwnterm-darwin-arm64"
      sha256 "49b71f1440c59fe7cc292008ccc15477752a1e373813c5c3d773fbd176482cbb"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.11.1/pwnterm-darwin-amd64"
      sha256 "50345cb06b4dadfa96cd38afcb569f14ee2c2bcb957fc79ab0b364928272b8a7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.11.1/pwnterm-linux-arm64"
      sha256 "7537b8f501b536e02d8c620ac60d961718c9a4360de70ceddfc1ce90b0a285a7"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.11.1/pwnterm-linux-amd64"
      sha256 "a94311325f3d67b0c45fd083f2a929304c0575afdf5defffa4b682639467edf4"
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
