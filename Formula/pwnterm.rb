class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "2.0.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v2.0.1/pwnterm-darwin-arm64"
      sha256 "5d60fec2eb033d88c98e0f1bb3dfbe49adbafb45026deba760afa0504f8df141"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v2.0.1/pwnterm-darwin-amd64"
      sha256 "e5ce1645f702c841e6714cb8328d2a85f26293932e0d8d14f6298d591fabea0d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v2.0.1/pwnterm-linux-arm64"
      sha256 "aa60bd94ba128a35cf40941ea40f0d432b0638efb39c55f3539b2a9330b99cae"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v2.0.1/pwnterm-linux-amd64"
      sha256 "8794b4c5ae9e15d16503e3639cba2f8567968778d8b4a56bce3fdceffcd48b0c"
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
