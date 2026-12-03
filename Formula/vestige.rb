class Vestige < Formula
  desc "Deterministic OS, safety kernel & zero-vector causal memory for AI agents"
  homepage "https://github.com/samvallad33/vestige"
  version "7.1.0"
  license "AGPL-3.0-only"

  on_arm do
    on_macos do
      url "https://github.com/samvallad33/vestige/releases/download/v7.1.0/vestige-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "d558d8a9b8e40a1caa9de3997a1fadb7c2154e738e5f5833a1428bf17eaf3578"
    end
    on_linux do
      url "https://github.com/samvallad33/vestige/releases/download/v7.1.0/vestige-mcp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a5ac2bbebdbe9cbbedff8b73b4eee6ee14873c2b041c789435be39a94549682c"
    end
  end
  on_intel do
    on_macos do
      url "https://github.com/samvallad33/vestige/releases/download/v7.1.0/vestige-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "79e64135295a77e3dd98f9281ae7a57e90783f0d04efa7a81dadea5f3590eab7"
    end
    on_linux do
      url "https://github.com/samvallad33/vestige/releases/download/v7.1.0/vestige-mcp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c353c811b74585c27b0d600b5f25c85f71619f2b3877d395aa094da0ca9c6bf4"
    end
  end

  def install
    bin.install "vestige-mcp", "vestige", "vestige-hook", "vestige-restore", "vestige-upgrade"
  end

  def caveats
    <<~EOS
      Wire Vestige into Claude Code, Cursor, Windsurf, or Antigravity:
        claude mcp add vestige vestige-mcp -s user
      Or run:
        vestige --help
    EOS
  end

  test do
    assert_match "7.1.0", shell_output("#{bin}/vestige-mcp --version")
    assert_predicate bin/"vestige-hook", :executable?
    assert_predicate bin/"vestige-upgrade", :executable?
  end
end
