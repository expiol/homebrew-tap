class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "1.1.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v1.1.0/pwnterm-darwin-arm64"
      sha256 "02c327ea3ce1009c376ee05e73a2d39bb1eb1c25364dc9887aefdea16c53cc4c"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v1.1.0/pwnterm-darwin-amd64"
      sha256 "597c0566ef7987d3a7348cebb69d83e06e98c54971695f7f42a9574129aaa576"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v1.1.0/pwnterm-linux-arm64"
      sha256 "791c969ccfd8a735a0386219522cfb3fca047979c0a420ca3553ff812f5c434d"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v1.1.0/pwnterm-linux-amd64"
      sha256 "2f65933c6165fe7e17d19797fbeaaacdb48a580bde46d31997af749cca0aea06"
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
