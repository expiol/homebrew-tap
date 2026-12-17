class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with picker pages, fallback, retry and MCP"
  homepage "https://github.com/expiol/pwnterm"
  version "1.0.5"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v1.0.5/pwnterm-darwin-arm64"
      sha256 "9944f948c747fe96c8e58f7fb15860623061de43811dc6b954ca562c1a0129dc"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v1.0.5/pwnterm-darwin-amd64"
      sha256 "b21f849b00a99b3fe6cc3b5463a261f7fe5af936ee5a4f5c4787406a12d406ba"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v1.0.5/pwnterm-linux-arm64"
      sha256 "9ad125b0ae676f7c24b754da35e7796dffcd33f769564309e3eb64ac11e9292f"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v1.0.5/pwnterm-linux-amd64"
      sha256 "0627b6948acb708e7a0d0d944ab93cc14858ac7672de52c41de656d09726b7f2"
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
