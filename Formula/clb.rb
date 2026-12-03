class Clb < Formula
  desc "Run and control Claude Code CLI sessions from a terminal, browser or Telegram"
  homepage "https://github.com/AbwlfazlMousavi/clb"
  url "https://github.com/AbwlfazlMousavi/clb/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "902416b1d43a36c1ce35d3f45bc25bbe88782196fc5a097222e4fea9fac92ad9"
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
