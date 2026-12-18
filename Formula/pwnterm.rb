class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "2.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v2.1.1/pwnterm-darwin-arm64"
      sha256 "ee096ef4db08dfcbeb77fa86f1c48bc7b2fff3a6fdedd80e66aff95f4c0e635c"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v2.1.1/pwnterm-darwin-amd64"
      sha256 "315cada53c03e9f14cf3cdf45f9e661a25aede3431bab04ddf79126a7a513ec4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v2.1.1/pwnterm-linux-arm64"
      sha256 "9750e23af443aed66b6756cebb8b92b927c1a6b15265f0c054da09ef7062ca83"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v2.1.1/pwnterm-linux-amd64"
      sha256 "28a056ecd3944cceba4758ab21e401a746931c4c1fde0063cb6763d6753eb550"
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
