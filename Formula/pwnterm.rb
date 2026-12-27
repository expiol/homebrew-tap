class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "3.8.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.8.0/pwnterm-darwin-arm64"
      sha256 "1020a9752dd48391813925ab1e9b7dae1ccb405ec34fe89d95bd4fa5167a0a7f"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.8.0/pwnterm-darwin-amd64"
      sha256 "7b6374677e775b8b6ddc79bce3e644472b3127a0906b5b1ed37cda249b1a71c7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.8.0/pwnterm-linux-arm64"
      sha256 "85273dd13666d7535b3ef58783f5ff235cc3b1279abebf9f91abb7a7e0403371"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.8.0/pwnterm-linux-amd64"
      sha256 "c8de6ee4ac0e8cd1126e8ba5ff531c61aa45d096036ce45bb8f94e09c0a9729c"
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
