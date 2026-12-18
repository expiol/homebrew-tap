class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "2.0.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v2.0.6/pwnterm-darwin-arm64"
      sha256 "d1b1704e4b2807357158c757074b89cff9a423c860d4b48d658eea9d7718894a"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v2.0.6/pwnterm-darwin-amd64"
      sha256 "7ade08ba78ddd466ac07b07c437095f154fbddf5cd5e83220d068ee7c06d952f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v2.0.6/pwnterm-linux-arm64"
      sha256 "ac649c8dfffc3edcebfd7f04fad754ebfaa9f8522804f2b391d63cb666a21e30"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v2.0.6/pwnterm-linux-amd64"
      sha256 "08f074b6781dadb422314026dd8e90a9c4bd4488e6380d29b34d737724b986d2"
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
