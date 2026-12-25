class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "3.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.6.0/pwnterm-darwin-arm64"
      sha256 "92abaccda5ab211342c4ab59e68c972303067616920647370964d1a135ee18bb"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.6.0/pwnterm-darwin-amd64"
      sha256 "bed91854de21e458472a281064ec5248ed32274ffc5de5b635b7d074ea1fd9a5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.6.0/pwnterm-linux-arm64"
      sha256 "71574acada650a33acb4634fbfe3be957b47f2ae468ec845a1f5417b3d036ae8"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.6.0/pwnterm-linux-amd64"
      sha256 "d50f97da3c045aa51a340a6682a839236f5118a60ec03b6949567916d8f97e67"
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
