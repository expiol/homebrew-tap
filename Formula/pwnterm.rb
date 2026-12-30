class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "3.11.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.11.0/pwnterm-darwin-arm64"
      sha256 "dde32bc9aba83931ebe9a8d7830b964a3e21351e775f9b44affbd491f60f7a5e"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.11.0/pwnterm-darwin-amd64"
      sha256 "172e5ced537246bfdb4d3ce453130a0324bd81bf0cd05321330ec5e3abac3367"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.11.0/pwnterm-linux-arm64"
      sha256 "086eb642a9689ee4ede28399e811ba55ca0d321b76af9cc54f3b169e71b91092"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.11.0/pwnterm-linux-amd64"
      sha256 "7259b51351dc3f8a8633ad5c027034c21a758044fa44db5e74ff003dd9eee2cb"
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
