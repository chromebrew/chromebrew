require 'buildsystems/pip'

class Py3_docutils < Pip
  description 'Docutils is an open-source text processing system for processing plaintext documentation into useful formats, such as HTML, LaTeX, man-pages, open-document or XML.'
  homepage 'http://docutils.sourceforge.net/'
  version "0.23.1-#{CREW_PY_VER}"
  license 'BSD-2, GPL-3 and public-domain'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '7023dd6185c80f1f9dd31d8e2806a42d45864b5880178fa3a19af3e0545110e9',
     armv7l: '7023dd6185c80f1f9dd31d8e2806a42d45864b5880178fa3a19af3e0545110e9',
       i686: 'fc5c8f0718880b2929e2297a32e74cb1e509a8c2c8fc623d04dcaf3c0749f407',
     x86_64: 'e2e5e5917dad1f024ed88ff7c4c6f0ab8c9fd7bcd17e5db09a56577a0c4576d5'
  })

  depends_on 'python3' => :logical

  no_source_build
end
