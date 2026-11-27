class Mediate < Formula
  desc "Standardize photos and videos with strict validation before trashing originals"
  homepage "https://github.com/eddysant/mediate"
  url "https://github.com/eddysant/mediate/archive/refs/tags/v0.20.0.tar.gz"
  sha256 "6c573a6701fca5905b331b036a401a17ad866d8ce2a3412e06ca8bfe29a70467"
  license "MIT"

  depends_on "exiftool"
  depends_on "ffmpeg"
  depends_on "jpeg-turbo"
  depends_on "python@3.15"
  depends_on "webp"

  def install
    libexec.install "mediate"
    python = formula_opt_bin("python@3.15")/"python3.15"
    (bin/"mediate").write <<~SH
      #!/bin/bash
      PYTHONPATH="#{libexec}" exec "#{python}" -m mediate "$@"
    SH
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mediate --version")
  end
end
