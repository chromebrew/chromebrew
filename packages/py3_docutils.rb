require 'buildsystems/pip'

class Py3_docutils < Pip
  description 'Docutils is an open-source text processing system for processing plaintext documentation into useful formats, such as HTML, LaTeX, man-pages, open-document or XML.'
  homepage 'http://docutils.sourceforge.net/'
  version "0.23.2-#{CREW_PY_VER}"
  license 'BSD-2, GPL-3 and public-domain'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '6908e1a6ba0020d5c9a6f0c96a51da931f641e30397fbbd562cb3faa737428a5',
     armv7l: '6908e1a6ba0020d5c9a6f0c96a51da931f641e30397fbbd562cb3faa737428a5',
       i686: '33f7c63451655a014509917626cfe0650de5ded748c54affdc9ccaf36f074aa0',
     x86_64: 'c6543bafbf54c591cec82b21c9546ad99ccdd7f15e8ae7736c8534fbfa5a0c94'
  })

  depends_on 'python3' => :logical

  no_source_build
end
