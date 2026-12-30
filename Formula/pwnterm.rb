class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "3.10.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.10.0/pwnterm-darwin-arm64"
      sha256 "eb1e99391c3272c00fec2c934feb31378ce586572de1d9a88f9b3058cecf26c7"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.10.0/pwnterm-darwin-amd64"
      sha256 "b6590c3dd7f43e00d8852de87df0d155930eac43470358b6c36737e32f4d0048"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.10.0/pwnterm-linux-arm64"
      sha256 "16588188e90e577a5a07bc58610f71a01c3edba4d5271223a6d1503e202c2774"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.10.0/pwnterm-linux-amd64"
      sha256 "90395c6ecc190c7979a81402c8a51301e6915076ce7d07fd15e4308e5598d4b8"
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
