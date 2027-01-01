class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "3.17.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.17.0/pwnterm-darwin-arm64"
      sha256 "a51848afbb37af5c2e8c400659b0aa84ab702128acf4d8eafdae8a06f673c7ce"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.17.0/pwnterm-darwin-amd64"
      sha256 "a55a171e0d377d7afe28950b66ee4192f208da932b7ebfa67614f1f9f7daa5b8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.17.0/pwnterm-linux-arm64"
      sha256 "22a5314c4cb5d1f1835ffdc3621ca0f1fbfdb302f2ba97b3303ffe7be84200c4"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.17.0/pwnterm-linux-amd64"
      sha256 "7ba41e7b2f76dafddb560983caa03fa336355e288bad5f67b9cc7017c3ed4e1b"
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
