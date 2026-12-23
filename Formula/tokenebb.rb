class Tokenebb < Formula
  desc "Claude Code and Codex usage limits in one place"
  homepage "https://lvdamaceno.github.io/tokenebb/"
  url "https://github.com/lvdamaceno/tokenebb/archive/refs/tags/v0.8.1.tar.gz"
  sha256 "1d7504cc2bf7d29679378da9df9d398bda4312ad3bc4498efb6f4001851ca79a"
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
