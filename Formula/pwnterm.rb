class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "3.9.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.9.2/pwnterm-darwin-arm64"
      sha256 "4eb25e1474a306caa9ece2af87ec5dfbe4310225acbb12296c210402df3b61a6"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.9.2/pwnterm-darwin-amd64"
      sha256 "677f730ad53ce2800c87672dea1a6a3676c9519781b7cb867c92a1741577aab2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.9.2/pwnterm-linux-arm64"
      sha256 "720cff6c90cbaa54e99d7143e8b1bb49d4e7cabcb6722bc3ec4d01702b44a7f4"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.9.2/pwnterm-linux-amd64"
      sha256 "1067dff24fcbe0547142a4759664c72eb69c6da3123f5df25b51dec8d1badc82"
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
