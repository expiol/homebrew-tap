class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "2.0.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v2.0.5/pwnterm-darwin-arm64"
      sha256 "eb20feb23642ff22b197b3017470a84103de8ee6836134f94702753659a060be"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v2.0.5/pwnterm-darwin-amd64"
      sha256 "7802fbfcb019b870a5536ba0d908176be26bcafaa9583ccbb3f3c0fff23fdf10"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v2.0.5/pwnterm-linux-arm64"
      sha256 "3d6883e6047dee03e32184e1512cd444ee10151ea2024bab69d270bd1482ebb2"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v2.0.5/pwnterm-linux-amd64"
      sha256 "b13f0cb6bcc4b758f76c3b42b29fa782dbfa3aaa836a105c2c89b9baccadb9ec"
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
