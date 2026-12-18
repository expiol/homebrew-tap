class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "1.1.5"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v1.1.5/pwnterm-darwin-arm64"
      sha256 "5c55077cb187bd277f4225434ef892bdbfd456186bc63d35148b5116e6b14f31"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v1.1.5/pwnterm-darwin-amd64"
      sha256 "076825fab0b80cb2773b034995d3b1c16770d1cf67c63047c6da14c633bc439e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v1.1.5/pwnterm-linux-arm64"
      sha256 "874230d53f790ee6cafd47c147c21be67bb275d518de1b92ec391db33cffe24b"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v1.1.5/pwnterm-linux-amd64"
      sha256 "0f893de664eb92aa1f3177e14e7e22ea45b3b7d1b8e5b4584f80e1764ee06381"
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
