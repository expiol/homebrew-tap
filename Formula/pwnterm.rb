class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "1.1.4"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v1.1.4/pwnterm-darwin-arm64"
      sha256 "9a52d180d738a04c3e645a9bb4224eb1d58707b4fc9b83dd472250098a7844e3"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v1.1.4/pwnterm-darwin-amd64"
      sha256 "bf063246e8845d60982b8101ffdea2791b757a14a92ef0c4421bbe48bfaab41e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v1.1.4/pwnterm-linux-arm64"
      sha256 "2d1632d24cc3d56444477e2cf470ffaa386453106a9f1930b6d116a38613072c"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v1.1.4/pwnterm-linux-amd64"
      sha256 "dd8bab48856375370951fe08e9a31f345338edcbe3cdebfd55120abce3582ad2"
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
