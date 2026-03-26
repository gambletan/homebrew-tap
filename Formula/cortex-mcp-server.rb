class CortexMcpServer < Formula
  desc "Private, local memory engine for personal AI agents"
  homepage "https://github.com/gambletan/cortex"
  version "2.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gambletan/cortex/releases/download/v1.7.0/cortex-mcp-server-darwin-arm64.tar.gz"
      sha256 "79fda0fab4609a2826e11806678d67cb9ee84d9663825cada263dd219cba465d"
    else
      url "https://github.com/gambletan/cortex/releases/download/v1.7.0/cortex-mcp-server-darwin-x86_64.tar.gz"
      sha256 "c161c9c932d5b1d15c6a3b916dc8dfd0f03f7dfb9f1687b298b963d2a3604702"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/gambletan/cortex/releases/download/v1.7.0/cortex-mcp-server-linux-x86_64.tar.gz"
      sha256 "dbac27f4cda2202548826b1c350703e6e429f636e52926a6b17c2d49a63f96de"
    end
  end

  def install
    bin.install "cortex-mcp-server"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cortex-mcp-server --version")
  end
end
