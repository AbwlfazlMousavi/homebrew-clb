class Clb < Formula
  desc "Run and control Claude Code and Codex sessions via terminal, web or Telegram"
  homepage "https://github.com/AbwlfazlMousavi/clb"
  url "https://github.com/AbwlfazlMousavi/clb/archive/refs/tags/v0.1.13.tar.gz"
  sha256 "70afbbfede0be0d46b7f28878245184b1d728072096a0a46c8c341e0e78523b0"
  head "https://github.com/AbwlfazlMousavi/clb.git", branch: "main"

  depends_on "rust" => :build
  depends_on :macos
  depends_on "tmux"

  def install
    system "cargo", "install", "--bin", "clb", *std_cargo_args
  end

  def caveats
    <<~EOS
      Install Claude Code or Codex CLI separately and log in.
      Then run:
        clb init
        clb doctor
    EOS
  end

  test do
    assert_match "clb #{version}", shell_output("#{bin}/clb --version")
    assert_match "Run and control Claude Code and Codex CLI sessions", shell_output("#{bin}/clb --help")
  end
end
