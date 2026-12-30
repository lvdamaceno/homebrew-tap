class Tokenebb < Formula
  desc "Claude Code and Codex usage limits in one place"
  homepage "https://lvdamaceno.github.io/tokenebb/"
  url "https://github.com/lvdamaceno/tokenebb/archive/refs/tags/v0.10.0.tar.gz"
  sha256 "4a684e438487b8982b8fdfde88307c09eb16b3671dd2ae6d6d45c44edd673f0e"
  license "MIT"

  depends_on "python@3.13"

  def install
    libexec.install Dir["*.py"], "painel.html", "menubar", "skill"
    (bin/"tokenebb").write <<~SH
      #!/bin/sh
      exec "#{Formula["python@3.13"].opt_bin}/python3.13" "#{libexec}/tokenebb.py" "$@"
    SH
  end

  def caveats
    <<~TEXT
      Finish the setup:     tokenebb install
      Before uninstalling:  tokenebb uninstall
    TEXT
  end

  test do
    assert_match "tokenebb", shell_output("#{bin}/tokenebb help 2>&1", 1)
  end
end
