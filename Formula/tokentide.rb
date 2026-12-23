class Tokentide < Formula
  desc "Claude Code and Codex usage limits in one place"
  homepage "https://lvdamaceno.github.io/tokentide/"
  url "https://github.com/lvdamaceno/tokentide/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "b99cb527578c025bcd1d62d4b9c08e497836590b22b61a8d24407ab9ae06efa4"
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
