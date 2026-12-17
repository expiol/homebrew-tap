class Pwnterm < Formula
  desc "Autonomous red-team CLI agent with SQLite attack graph, BOLA matrix, proxy pinning and /remote Kanban"
  homepage "https://pwnterm.sh"
  version "1.1.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v1.1.1/pwnterm-darwin-arm64"
      sha256 "8714113e3afa8ae618c02387d5c181e6258096576bd7474ffc0bbe6bc196d5c6"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v1.1.1/pwnterm-darwin-amd64"
      sha256 "251b15725244c4ee01121f8e06e2526fba6364d4059a67d3107a945595b09f7b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/expiol/pwnterm/releases/download/v1.1.1/pwnterm-linux-arm64"
      sha256 "0989a2bc6a6b54eb2a20d24facb3da0bb777f97fd2fccc96fd21077487530266"
    else
      url "https://github.com/expiol/pwnterm/releases/download/v1.1.1/pwnterm-linux-amd64"
      sha256 "9ce439755b97c87987ceecaed73701df6006e199cf0fdc2584d1ce9f041ec663"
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
