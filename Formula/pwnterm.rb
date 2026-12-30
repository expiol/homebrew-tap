class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "3.12.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.12.0/pwnterm-darwin-arm64"
      sha256 "96baeb8d343543084cb210c7dd9cbb22da87487775204e778e45cd9ff52988d5"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.12.0/pwnterm-darwin-amd64"
      sha256 "429fa530578bce166385e02607c0d9cd4f7b39ebde0f7a93a2656803809658f2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.12.0/pwnterm-linux-arm64"
      sha256 "bbfde34443bbb259e78e3f2339bbee61303e27e0f13717d815b93c56d39056a8"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.12.0/pwnterm-linux-amd64"
      sha256 "ae3013fd3ef39dfda5746d3679585abce3055f28fb451bba4f398fe793651668"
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
