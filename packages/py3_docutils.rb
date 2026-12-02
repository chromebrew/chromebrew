require 'buildsystems/pip'

class Py3_docutils < Pip
  description 'Docutils is an open-source text processing system for processing plaintext documentation into useful formats, such as HTML, LaTeX, man-pages, open-document or XML.'
  homepage 'http://docutils.sourceforge.net/'
  version "0.23-#{CREW_PY_VER}"
  license 'BSD-2, GPL-3 and public-domain'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'e19ecc8eb0d193029e213cd121e912eb72304b2e7b0ed7b8ec29a21dcbc021d5',
     armv7l: 'e19ecc8eb0d193029e213cd121e912eb72304b2e7b0ed7b8ec29a21dcbc021d5',
       i686: '59664af1dec2841d3732fce53442c4eeb72ff2cb21d6c79fd7458d57f186e30b',
     x86_64: '23af359b68b68916723ea6597ff38a3daa4f24b707e5e7473f4afd28f408f72f'
  })

  depends_on 'python3' => :logical

  no_source_build
end
