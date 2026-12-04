class Vestige < Formula
  desc "Local Rust safety kernel, 102 PreToolUse guardrails, and causal agent memory"
  homepage "https://samvallad33.github.io/vestige/"
  version "7.1.1"
  license "AGPL-3.0-only"

  on_arm do
    on_macos do
      url "https://github.com/samvallad33/vestige/releases/download/v7.1.1/vestige-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "f167036517c2dd89fc4ec71bc40e9a4349db20fb116dee25a76c7342f7363be8"
    end
    on_linux do
      url "https://github.com/samvallad33/vestige/releases/download/v7.1.1/vestige-mcp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "707066ba82d3f25111291ab04cd96b59b9561682ef586a3f81c0eedb59e51eb0"
    end
  end
  on_intel do
    on_macos do
      url "https://github.com/samvallad33/vestige/releases/download/v7.1.1/vestige-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "f19a48be1d8062c37a709380b55f65dfcb1188fc5e42f020a4ef2b89903a519f"
    end
    on_linux do
      url "https://github.com/samvallad33/vestige/releases/download/v7.1.1/vestige-mcp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4b9e10310781733aeff41432772319527145db42de45b02e613f129a2abde760"
    end
  end

  def install
    bin.install "vestige-mcp", "vestige", "vestige-hook", "vestige-restore", "vestige-upgrade"
  end

  def caveats
    <<~EOS
      Wire Vestige into Antigravity, Claude Code, Cursor, Codex, and Windsurf:
        npx @vestige/init
      Or run:
        vestige --help
    EOS
  end

  test do
    assert_match "7.1.1", shell_output("#{bin}/vestige-mcp --version")
    assert_match "7.1.1", shell_output("#{bin}/vestige-hook --version")
    assert_predicate bin/"vestige-hook", :executable?
    assert_predicate bin/"vestige-upgrade", :executable?
  end
end
