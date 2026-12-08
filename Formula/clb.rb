class Clb < Formula
  desc "Run and control Claude Code CLI sessions from a terminal, browser or Telegram"
  homepage "https://github.com/AbwlfazlMousavi/clb"
  url "https://github.com/AbwlfazlMousavi/clb/archive/refs/tags/v0.1.6.tar.gz"
  sha256 "06540c9d45964f716d8d70b3e653020ecb976007b65c684930ee84485a2a9fa4"
  head "https://github.com/AbwlfazlMousavi/clb.git", branch: "main"

  depends_on "rust" => :build
  depends_on :macos
  depends_on "tmux"

  def install
    system "cargo", "install", "--bin", "clb", *std_cargo_args
  end

  def caveats
    <<~EOS
      clb drives the Claude Code CLI, which is installed on its own:
        https://code.claude.com
      Then run:
        clb init
        clb doctor
    EOS
  end

  test do
    assert_match "clb #{version}", shell_output("#{bin}/clb --version")
    assert_match "Run and control Claude Code CLI sessions", shell_output("#{bin}/clb --help")
  end
end
