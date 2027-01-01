class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "3.16.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.16.3/pwnterm-darwin-arm64"
      sha256 "c64e557d33c2dbf31d2f89e3172f395f45f9493ec18714751628d7fd4edad714"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.16.3/pwnterm-darwin-amd64"
      sha256 "dcb0a40fbd0d19ae7f9ef3252a0152bf21fe921e629f0bbcfb1df41be9ddce3f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.16.3/pwnterm-linux-arm64"
      sha256 "5170263ae07a962c694464efcebfd6bc8932fc15f502017cd059a07118f0f05e"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.16.3/pwnterm-linux-amd64"
      sha256 "e421bfcc868e3c8ab4b2af428dd938ad962d7cd9d7a62cad3a92cd5f44ce4f69"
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
