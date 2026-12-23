class Tokenebb < Formula
  desc "Claude Code and Codex usage limits in one place"
  homepage "https://lvdamaceno.github.io/tokenebb/"
  url "https://github.com/lvdamaceno/tokenebb/archive/refs/tags/v0.8.2.tar.gz"
  sha256 "38166c23852805d6a1e4f6ec0560d8d7fa2ec57bbed3b7c0a383615c83f3af95"
  license "MIT"

  depends_on "python@3.13"

  def install
    libexec.install Dir["*.py"], "painel.html", "menubar"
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
