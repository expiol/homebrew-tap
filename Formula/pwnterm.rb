class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "1.1.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v1.1.2/pwnterm-darwin-arm64"
      sha256 "a42d2a9e24b94b41b12ab19e2f83d9175c0771a8e63fc4968369314282444f5f"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v1.1.2/pwnterm-darwin-amd64"
      sha256 "5dcb6fd67bb3e3bf97c8f18202e4d560a86d96c9b3dbfc2d53fb28ed262a022c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v1.1.2/pwnterm-linux-arm64"
      sha256 "790fbb179a273b734cf7341a66a994174386c275b6fefe4af02cebb6bf7228ad"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v1.1.2/pwnterm-linux-amd64"
      sha256 "2d815153d626d06c55d295f3c38141670df435ab67682c51975b45122a21de98"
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
