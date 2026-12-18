class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "2.0.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v2.0.4/pwnterm-darwin-arm64"
      sha256 "2135db99584631af22908d46b63b88bb1053da27ba1c35bac1ce9072b046da9f"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v2.0.4/pwnterm-darwin-amd64"
      sha256 "d99e200201f8732ef7b8237393bee0a308bb06127f735c271dba7ebd5f8f4851"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v2.0.4/pwnterm-linux-arm64"
      sha256 "3001a2b1c5c8f1441d37b887dd521303ddc00b3f48a73b1286fdca9213d65791"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v2.0.4/pwnterm-linux-amd64"
      sha256 "459719e378802994c1bb8b09ea118302c4f04f6b2b1a5437b221ab31d1fe0b4e"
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
