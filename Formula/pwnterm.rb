class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "1.1.6"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v1.1.6/pwnterm-darwin-arm64"
      sha256 "35483292055189f1751512552565e60267db5f0ec3c87830ac24d583b5934a06"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v1.1.6/pwnterm-darwin-amd64"
      sha256 "b5a6e7ded5ade6d3314ff98b98c594b2b0defaead98422c6f9f44fc4008e94ab"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v1.1.6/pwnterm-linux-arm64"
      sha256 "d0f91fd23e62af288c9ab6b1a88c8652144c49877a5d0deb68628e2bf6e889e9"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v1.1.6/pwnterm-linux-amd64"
      sha256 "a03ddac318d5a0fea1dbbc8c299e76e479d6d4b3c2b364dde16fef95806a0fa7"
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
