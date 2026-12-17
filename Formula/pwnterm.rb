class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with picker pages, fallback, retry and MCP"
  homepage "https://github.com/expiol/pwnterm"
  version "1.0.6"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v1.0.6/pwnterm-darwin-arm64"
      sha256 "92bb7db76124881912ab06d962f32ab863c5f9da9f7534b5193e952271a4179d"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v1.0.6/pwnterm-darwin-amd64"
      sha256 "33cc2a907d773d76de62fc6516a6cf2d9baaded3ef8b2904dcb4732c48ca38d1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v1.0.6/pwnterm-linux-arm64"
      sha256 "e1b57f6146f810d39886d2b901f09709a0f1be61a7b34ad9247677dd31244756"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v1.0.6/pwnterm-linux-amd64"
      sha256 "203b02cfa98e9b45c4575feb15c0d31d2ae3bfb42a1b96b73938888aef5dd3c4"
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
