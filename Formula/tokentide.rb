class Tokentide < Formula
  desc "Claude Code and Codex usage limits in one place"
  homepage "https://lvdamaceno.github.io/tokentide/"
  url "https://github.com/lvdamaceno/tokentide/archive/refs/tags/v0.7.0.tar.gz"
  sha256 "d4b3f94dbfa7ead88a0689bb3ab802d2a8c75d5a235958f52ecf7d53bc17ee9c"
  license "MIT"

  depends_on "python@3.13"

  def install
    libexec.install Dir["*.py"], "painel.html", "menubar"
    (bin/"tokentide").write <<~SH
      #!/bin/sh
      exec "#{Formula["python@3.13"].opt_bin}/python3.13" "#{libexec}/tokentide.py" "$@"
    SH
  end

  def caveats
    <<~TEXT
      Finish the setup:     tokentide install
      Before uninstalling:  tokentide uninstall
    TEXT
  end

  test do
    assert_match "tokentide", shell_output("#{bin}/tokentide help 2>&1", 1)
  end
end
