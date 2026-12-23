class Tokentide < Formula
  desc "Claude Code and Codex usage limits in one place"
  homepage "https://lvdamaceno.github.io/tokentide/"
  url "https://github.com/lvdamaceno/tokentide/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "9fffd941241b108fa286f8db3931212b7f78a1646c7611962120685031f3b834"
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
