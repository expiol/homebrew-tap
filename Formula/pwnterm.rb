class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "3.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.3.0/pwnterm-darwin-arm64"
      sha256 "26a794604bb6f155116a92eadfa717727be2a913bcbdbbe0d6f88308a04bae07"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.3.0/pwnterm-darwin-amd64"
      sha256 "5decf1e38020fecc44df09f7aef34fbba06e52356ef6bc72c1a6f9af52e5bb6e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.3.0/pwnterm-linux-arm64"
      sha256 "fa0d33cee750729d40054f272f11e1882204584d55e41463c4b59a0f99c5e112"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.3.0/pwnterm-linux-amd64"
      sha256 "ab0091d66fa76fd36226142274e2069c2185be99dcf0c92f4597e6c83ec51eff"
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
