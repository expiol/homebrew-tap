class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "2.0.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v2.0.3/pwnterm-darwin-arm64"
      sha256 "c7e95f58d88f43f5ecdece507ca7be2438f133fd008adec2eaf0c1382bbfd27d"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v2.0.3/pwnterm-darwin-amd64"
      sha256 "91a0d64518000e8f354b867ddd6a110a384306129de4f6fe6e231b7f0af7ea59"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v2.0.3/pwnterm-linux-arm64"
      sha256 "40cbba8a687c9ae6f4f3a6b531e67840d60efd23ba000b3fa295b2f450451224"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v2.0.3/pwnterm-linux-amd64"
      sha256 "650ced42f7139d4500a04aa48079bb910ad78ec744f68a4f586d614219ee91a3"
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
