class Tokenebb < Formula
  desc "Claude Code and Codex usage limits in one place"
  homepage "https://lvdamaceno.github.io/tokenebb/"
  url "https://github.com/lvdamaceno/tokenebb/archive/refs/tags/v0.9.0.tar.gz"
  sha256 "5ca2bcba17b57346238015fe0a054e857e5d1d59bab8547d4a266843bc4d3dce"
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
