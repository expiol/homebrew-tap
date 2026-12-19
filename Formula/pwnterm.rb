class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "3.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.5.0/pwnterm-darwin-arm64"
      sha256 "bc4d2f414787623b6e69e351ce50db8bce43c3daf1c5e3fca3e7174c84762efc"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.5.0/pwnterm-darwin-amd64"
      sha256 "beacbd762db3fd003dea74780c51f25c2a63c1d3fc613e004f05e880d1f30b1b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.5.0/pwnterm-linux-arm64"
      sha256 "3b9d63a933406635ee762d8ead063e2831fb269b04160cd004bfd4325cd169fa"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.5.0/pwnterm-linux-amd64"
      sha256 "caba677a4233622b795421e34fcb702a75d6d8d1dfb8812b3194c5fbae14ccf6"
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
