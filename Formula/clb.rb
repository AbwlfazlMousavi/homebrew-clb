class Clb < Formula
  desc "Run and control Claude Code CLI sessions from a terminal, browser or Telegram"
  homepage "https://github.com/AbwlfazlMousavi/clb"
  url "https://github.com/AbwlfazlMousavi/clb/archive/refs/tags/v0.1.3.tar.gz"
  sha256 "5aaa8bd14905394b475f44f1e6681abd122f7b2cbb64e712a31596c9c3ba7b05"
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
