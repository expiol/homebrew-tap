class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "2.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v2.2.0/pwnterm-darwin-arm64"
      sha256 "fca3a79b14b67736f76c85965d18dc32b8e0b5edfa240cb792d38b4ca8b39d29"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v2.2.0/pwnterm-darwin-amd64"
      sha256 "94af14517a1d0fe05002f55f944920799810938795a13307778a2aba923082d7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v2.2.0/pwnterm-linux-arm64"
      sha256 "d6a73599bb6702e0a9a21d82756e7c3bcd4f44d355fa9201eea5348a99b4d59e"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v2.2.0/pwnterm-linux-amd64"
      sha256 "45d8e88c4f5e2f43f04600283ebdbe324e35f2bea6fa73f9902e15fae17853d8"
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
