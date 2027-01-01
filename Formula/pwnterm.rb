class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "3.19.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.19.0/pwnterm-darwin-arm64"
      sha256 "c4054702456b028874c6ff570a02deebdc34bcdea32cd3f852d915e36f5a0432"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.19.0/pwnterm-darwin-amd64"
      sha256 "f291799e0fe3887e0dad3bc4847b49fbf18d3468fd75cd19e7c5abb3d81a6c7e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.19.0/pwnterm-linux-arm64"
      sha256 "eb3ab36f57364cd5894695a58dc8fd1ef4c97ef5faddd6e17669c610cc0a463c"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.19.0/pwnterm-linux-amd64"
      sha256 "3f9ad0affe973c226bf327d411130c7cde65f3bc40a76cd9fda399d4ce175e22"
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
