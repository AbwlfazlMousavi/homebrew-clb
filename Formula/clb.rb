class Clb < Formula
  desc "Run and control Claude Code and Codex sessions via terminal, web or Telegram"
  homepage "https://github.com/AbwlfazlMousavi/clb"
  url "https://github.com/AbwlfazlMousavi/clb/archive/refs/tags/v0.1.9.tar.gz"
  sha256 "8660b6912a5c733bba7417b074831dcc2cc930fff59f815e7c6c25df4c67162c"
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
