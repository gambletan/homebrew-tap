class CortexMcpServer < Formula
  desc "Memory for AI agents that never leaves your device (local-first, MCP)"
  homepage "https://github.com/gambletan/cortex"
  version "2.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gambletan/cortex/releases/download/v2.2.0/cortex-mcp-server-darwin-arm64.tar.gz"
      sha256 "a0186d0c8e23b43ea146b33cc5f98619ac507a9e5816a42d9ecb5d0e5cd9217d"
    else
      url "https://github.com/gambletan/cortex/releases/download/v2.2.0/cortex-mcp-server-darwin-x86_64.tar.gz"
      sha256 "a923be8216444bbb50448bcdbaa29b762ad3a685add22f45ad5f4309e338f910"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/gambletan/cortex/releases/download/v2.2.0/cortex-mcp-server-linux-x86_64.tar.gz"
      sha256 "17eb66c826b22cb05bb6c5e5a93e31866f2e4397ff2999f7859f4e3fe0fd2c5c"
    end
  end

  def install
    bin.install "cortex-mcp-server"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cortex-mcp-server --version")
  end
end
