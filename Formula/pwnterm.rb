class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "3.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.4.0/pwnterm-darwin-arm64"
      sha256 "5c3c36e73a9f833571c87a4a8ed61004c4eb88c5e75ad0a8208338107c8f14f9"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.4.0/pwnterm-darwin-amd64"
      sha256 "a66dc7196f01d60a2d05f0cbf338ba7eb4e9f7a4e9d41581cd2d7f70936036d7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.4.0/pwnterm-linux-arm64"
      sha256 "eab82ff116a2be299c6246c6749a80514af4ef9f0cd5cec2786d4d85ddb75da9"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.4.0/pwnterm-linux-amd64"
      sha256 "7267e92c45e8d2e710b5854c3474c1345637f66062919337061f2a2ee092b7de"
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
