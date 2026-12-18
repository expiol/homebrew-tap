class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "2.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v2.1.0/pwnterm-darwin-arm64"
      sha256 "7816baa00bc130270528fd34a804e9166ade3e5c1f3cfdfb9e2640c10ae31f5e"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v2.1.0/pwnterm-darwin-amd64"
      sha256 "3a67ba7ee249a2bb8729c87575dbd8110c423736b49b46fd39850619add798ec"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v2.1.0/pwnterm-linux-arm64"
      sha256 "326ad7d90407441940aa902d96d973f696383718382df614fac7be70c681adc1"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v2.1.0/pwnterm-linux-amd64"
      sha256 "6e70563025e8d59e278e2c4dbefb5fdb0f0c02fdff47d54ba71219304351f407"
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
