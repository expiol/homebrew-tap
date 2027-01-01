class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "3.18.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.18.0/pwnterm-darwin-arm64"
      sha256 "8a4f6b9f49ad0221e97cdbf9ac99f3b10a5b3eaae636f4a5dcd66dace6849168"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.18.0/pwnterm-darwin-amd64"
      sha256 "8d88a565c016530b25325193a1f71debfced26eb5cecf3f4361b3952f81b8d04"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.18.0/pwnterm-linux-arm64"
      sha256 "6aa5c1bb6f2a53997092bd876fc1c94bce4e20b09a384b7845aac3ba34164d2f"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.18.0/pwnterm-linux-amd64"
      sha256 "b27985b05dccc8eb0bc0a756950825fa90b55bb05e421a39174b292b22c97883"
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
