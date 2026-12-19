class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "3.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.2.0/pwnterm-darwin-arm64"
      sha256 "fd1abbc473228c5ad872076d700c93b8f271ea9e7fcf5bdf1f339a8ec38504d0"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.2.0/pwnterm-darwin-amd64"
      sha256 "4ed0ea4a3b355c93e1a005af1dc4dc1d2116745812742269b8e46fbe66c571e5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.2.0/pwnterm-linux-arm64"
      sha256 "18538960feb757af8c9f1625daa5412ea24812bf638bb14fa78f58d3ba1e99c8"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.2.0/pwnterm-linux-amd64"
      sha256 "01f55f40b63081aca3d9bccdad078ec5bbeddb0a0c758b559fdff7eb4afde561"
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
