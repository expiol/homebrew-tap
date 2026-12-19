class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "3.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.0.0/pwnterm-darwin-arm64"
      sha256 "395b7e93b49280f0db1019f053510df609a92d2d918f94a81a5d078aa883c45a"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.0.0/pwnterm-darwin-amd64"
      sha256 "cf0d31309d304e68534ff50d02a8f2b8d9b002243c71b5300cbce59d71bb20dd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.0.0/pwnterm-linux-arm64"
      sha256 "dcc5c1e4f7274366ddc0de7860d8cc81fecf6613e7ac43d5b52e01cabc83d05c"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.0.0/pwnterm-linux-amd64"
      sha256 "e9df95b0d24158e22556b28ba1c1f05d63b2daca85ee1f0dbbf228bd7895a758"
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
