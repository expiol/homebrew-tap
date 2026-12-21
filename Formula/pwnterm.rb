class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "3.5.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.5.1/pwnterm-darwin-arm64"
      sha256 "1d05cc3334553d8fdfc1a8f80869d0b4b0e70b301a8dd2cb6338832d4fb15968"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.5.1/pwnterm-darwin-amd64"
      sha256 "f475cdaa7647f4b8db261b6b33742a2e9ee5fd5dfd94435d0f630724b9ce2ec3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.5.1/pwnterm-linux-arm64"
      sha256 "6288923489d32e194e510218c5e1764c407a73dbba4efd63860d7970f32b9e4f"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.5.1/pwnterm-linux-amd64"
      sha256 "b4668c34070888555a7b283a839c4ba3668b8e0afc44da0bd9edaa0cf17a7413"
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
