class Vestige < Formula
  desc "Local Rust safety kernel, 102 PreToolUse guardrails, and causal agent memory"
  homepage "https://samvallad33.github.io/vestige/"
  version "7.2.1"
  license "AGPL-3.0-only"

  on_arm do
    on_macos do
      url "https://github.com/samvallad33/vestige/releases/download/v7.2.1/vestige-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "bab78274a9d117a3893636e1330ae43952b5a105f31f506639838d2c583678e5"
    end
    on_linux do
      url "https://github.com/samvallad33/vestige/releases/download/v7.2.1/vestige-mcp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b30db74a585f4f9e17db01610cff483988612c7bec2f9867c287401e8c06809c"
    end
  end
  on_intel do
    on_macos do
      url "https://github.com/samvallad33/vestige/releases/download/v7.2.1/vestige-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "16acdc1809b52ba88bc05037923a05f1417f6d89eebbf75e3b9b4b8b3c48daab"
    end
    on_linux do
      url "https://github.com/samvallad33/vestige/releases/download/v7.2.1/vestige-mcp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "be1eaa425f45bf41e61a47acf7b0ae4738234e9c8afab5e5a120a38bb0fa35f6"
    end
  end

  def install
    bin.install "vestige-mcp", "vestige", "vestige-hook", "vestige-restore", "vestige-upgrade"
  end

  def caveats
    <<~EOS
      Run Vestige CLI or connect MCP:
        vestige --help
        vestige-mcp --version
      Wire repository git hooks:
        vestige init --git-hooks
    EOS
  end

  test do
    assert_match "7.2.1", shell_output("#{bin}/vestige-mcp --version")
    assert_match "7.2.1", shell_output("#{bin}/vestige-hook --version")
    assert_predicate bin/"vestige-hook", :executable?
    assert_predicate bin/"vestige-upgrade", :executable?
  end
end
