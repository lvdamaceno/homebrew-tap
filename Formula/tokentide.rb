class Tokentide < Formula
  desc "Claude Code and Codex usage limits in one place"
  homepage "https://lvdamaceno.github.io/tokentide/"
  url "https://github.com/lvdamaceno/tokentide/archive/refs/tags/v0.4.1.tar.gz"
  sha256 "7161bec530f08cde27cdde479d322d5a5a6e657450bdc2dabea1e8ea3d5263e6"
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
