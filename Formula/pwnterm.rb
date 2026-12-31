class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "3.15.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.15.0/pwnterm-darwin-arm64"
      sha256 "00635f0536b9404485c22551bebc8d3995031a94bf0299569f5b42656faf6044"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.15.0/pwnterm-darwin-amd64"
      sha256 "4bc0071e8b92ccc48c0bb10dd92be1b663a7558f3e09ec5c9ca3053dafb3ad02"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.15.0/pwnterm-linux-arm64"
      sha256 "2c55005505838ba35cefd61b72c586f4faed8b93ef92b2edae1d94a55b2b8ac8"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.15.0/pwnterm-linux-amd64"
      sha256 "07e9b2e52221f3c00c5d77ba087e3be50456cbf92af21d6d0c2c544a58584b39"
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
