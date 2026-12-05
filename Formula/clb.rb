class Clb < Formula
  desc "Run and control Claude Code CLI sessions from a terminal, browser or Telegram"
  homepage "https://github.com/AbwlfazlMousavi/clb"
  url "https://github.com/AbwlfazlMousavi/clb/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "6fc73d8aec8435c7477f9c401e904f5702a1a05050e079fb7114204925998070"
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
