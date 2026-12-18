class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "2.0.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v2.0.2/pwnterm-darwin-arm64"
      sha256 "1ca17fc0ed30ab0e2e6dd513ab2538cceb75dbedfbd737b5615743a45c8efe83"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v2.0.2/pwnterm-darwin-amd64"
      sha256 "0fc74a6a721077de86dbe8de72dbbd1849bbd1e1e630453f390feef1501330ed"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v2.0.2/pwnterm-linux-arm64"
      sha256 "cc82abc77f7804cf8d816668db450bce73c44b832e229c26f1b0b6c1cc0cb206"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v2.0.2/pwnterm-linux-amd64"
      sha256 "fd03d8c920f1083d227552764ae9db85300f06d1512ed853afa7b5de24b74465"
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
