class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "3.7.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.7.0/pwnterm-darwin-arm64"
      sha256 "2859e2b56da410afc217269a624bc9fd89e35129a2976bf240b6bee8785297b0"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.7.0/pwnterm-darwin-amd64"
      sha256 "df9609d57ef4149054af4ccd587fd051c6deef11dd35d61d27baa8432d2e51bd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v3.7.0/pwnterm-linux-arm64"
      sha256 "1a28c1010e2c3ec1ed917ab3285339713ace20de349c1942aa691556ae4b6daa"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v3.7.0/pwnterm-linux-amd64"
      sha256 "2c05bdcd1f2f926fce8ca4b2d519fc7039a56a11d43d02a6fa43ea7afdf78cb0"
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
