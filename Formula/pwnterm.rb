class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "3.11.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.11.2/pwnterm-darwin-arm64"
      sha256 "0d3cd146f157036aefb8e1cc9cd59b6eddad3bdfaae4143977b68b30a6ee4682"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.11.2/pwnterm-darwin-amd64"
      sha256 "c43c4944a0e38ca2ef3db68844a3459f0d48f5f8ead70d10833fe78da0e92c06"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.11.2/pwnterm-linux-arm64"
      sha256 "d31faed015ef81c1fdd4057d96c2971d3cf1334db17dcf88a2c4d238dd2e2e29"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.11.2/pwnterm-linux-amd64"
      sha256 "98836ba07a4d949a9816207fee53cb4a6e8774a319ce2ab71e6356b05790647c"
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
