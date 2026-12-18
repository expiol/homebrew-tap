class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "1.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v1.2.0/pwnterm-darwin-arm64"
      sha256 "5762728a43d8eafbf5fcb4889ee538f7e80d529ac3992fb22e42c1d1827f722c"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v1.2.0/pwnterm-darwin-amd64"
      sha256 "23e5272522dee48571e1df31d7795d90556e26e13c5ba5a3e2b2feeb93d2979a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v1.2.0/pwnterm-linux-arm64"
      sha256 "3d85f4b47875e5735885734c8ee2d37183a274ed817ec9d69dfa2ed94de629fd"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v1.2.0/pwnterm-linux-amd64"
      sha256 "daacd122fb458379581bed5ed943711b4765b0fc43b765b8284a76d8cdddb76a"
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
