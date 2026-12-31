class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "3.14.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.14.0/pwnterm-darwin-arm64"
      sha256 "704beccf09678c2ca30f55f4f4e5f9ef84d8f31f484fd867714e2bdebe4caf57"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.14.0/pwnterm-darwin-amd64"
      sha256 "7394ba89f1d2c8d17c9a146c2e341a1ac358bbe0753dc4132cec0ef692799b84"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.14.0/pwnterm-linux-arm64"
      sha256 "fb57ce1568ec061a155ea16677ec450dfe3f41ee298aea15c499d2f0cc9007d8"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.14.0/pwnterm-linux-amd64"
      sha256 "7c5a1d3a34433836e5e0f96b86a617a5f43aa27e85fc2cc7f8c33527deea45f0"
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
