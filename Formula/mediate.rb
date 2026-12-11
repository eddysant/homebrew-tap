class Mediate < Formula
  desc "Standardize photos and videos with strict validation before trashing originals"
  homepage "https://github.com/eddysant/mediate"
  url "https://github.com/eddysant/mediate/archive/refs/tags/v0.21.0.tar.gz"
  sha256 "9d2e3fcea71cefbc79d6730a8d332ea0b4b3fa66d3f6411498b561aef691e897"
  license "MIT"

  depends_on "exiftool"
  depends_on "ffmpeg"
  depends_on "jpeg-turbo"
  depends_on "python@3.15"
  depends_on "webp"

  def install
    libexec.install "mediate"
    python = formula_opt_bin("python@3.15")/"python3.15"
    # -P: `python -m` otherwise puts the current directory ahead of
    # PYTHONPATH, so running mediate inside a folder holding a mediate.py or
    # mediate/ (say, a downloaded one) would run that code instead.
    (bin/"mediate").write <<~SH
      #!/bin/bash
      PYTHONPATH="#{libexec}" exec "#{python}" -P -m mediate "$@"
    SH
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mediate --version")
    # The test runs inside testpath: a mediate.py there must not shadow the
    # installed package.
    (testpath/"mediate.py").write "raise SystemExit('shadowed by the working directory')\n"
    assert_match version.to_s, shell_output("#{bin}/mediate --version")
  end
end
