class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "3.13.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.13.0/pwnterm-darwin-arm64"
      sha256 "62c669f09ecbc549c34e811de148a8983f09964902d9b59bac4ae123dc54cca6"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.13.0/pwnterm-darwin-amd64"
      sha256 "952ff0a816354687114741a2879eb849afd82ad6d95b0f9a3e4daee758f00a8e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.13.0/pwnterm-linux-arm64"
      sha256 "516b6a6c056b46076bdd838790a92bd9f986c4836e9f8b53fe4a8869fc051a52"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.13.0/pwnterm-linux-amd64"
      sha256 "764d682a87465cc4390c3ba18275a4995e3310959c67d8dbdf5d07b2db1e04a6"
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
