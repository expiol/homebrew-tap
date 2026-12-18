class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "2.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v2.0.0/pwnterm-darwin-arm64"
      sha256 "4b8bd8aef2baff406ae6ff1aa43c282280407c3cde7c3614cd26972bf020cb91"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v2.0.0/pwnterm-darwin-amd64"
      sha256 "cc131e328b70e463e4076bd861670edc60a0ba1e15ff0f673f6e02a5b2f5bdb8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v2.0.0/pwnterm-linux-arm64"
      sha256 "36f023f73c4d8cbef047d4c3aadcd4bd747b5f3e8a8ff85dc945fe48855f6dd1"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v2.0.0/pwnterm-linux-amd64"
      sha256 "694d7e32d74cf818810a5540193aea7e15365b96ed553efc15416dd653d4c849"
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
