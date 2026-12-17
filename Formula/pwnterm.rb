class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with picker pages, fallback, retry and MCP"
  homepage "https://pwnterm.sh"
  version "1.0.4"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v1.0.4/pwnterm-darwin-arm64"
      sha256 "76730f1163d661f9ed662a6cc1a61ec70c53e5f24dc843c0e884f6a49598017d"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v1.0.4/pwnterm-darwin-amd64"
      sha256 "4b0d60a02b63ac1104eb6344f57cfc775e6a32418d8496d1fd18c5a1bbba62af"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v1.0.4/pwnterm-linux-arm64"
      sha256 "3377869ee7bdc805a9dc272fb638248a758522dffa476ac6def012357ec1042f"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v1.0.4/pwnterm-linux-amd64"
      sha256 "95d1c84606ae48aff0099ecc7e812539728c2b86f0c7b22df3cf9cd8537964be"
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
