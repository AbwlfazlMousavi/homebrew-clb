class Clb < Formula
  desc "Run and control Claude Code and Codex sessions via terminal, web or Telegram"
  homepage "https://github.com/AbwlfazlMousavi/clb"
  url "https://github.com/AbwlfazlMousavi/clb/archive/refs/tags/v0.1.8.tar.gz"
  sha256 "adf1d2af539de11b970aff00ac9da7d8cf370490338f9e73308eeef15f8682a5"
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
