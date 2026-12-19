class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "3.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.1.0/pwnterm-darwin-arm64"
      sha256 "8605311c226607a6ce00a644d42d474ece6a5e25a409038c29b477937ddc98e8"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.1.0/pwnterm-darwin-amd64"
      sha256 "fee3fb269bf752e2237d7464eb1e43cc7d8b9e236c170e4673645de79b6634b6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.1.0/pwnterm-linux-arm64"
      sha256 "80dd1cef63962b64ded34c66d6d0a7da811161effe7906df3bcfb5cff795a85b"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.1.0/pwnterm-linux-amd64"
      sha256 "2a47f78e53989885a460e69b211c23f25d79012518d9d882f72207a89f4fd0c7"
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
