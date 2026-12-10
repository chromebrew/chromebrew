require 'buildsystems/pip'

class Py3_pypdf < Pip
  description 'A pure-python PDF library capable of splitting, merging, cropping, and transforming the pages of PDF files.'
  homepage 'https://github.com/py-pdf/pypdf'
  version "7.3.1-#{CREW_PY_VER}"
  license 'BSD-3-Clause'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'fdbef63075c2a10f8bb3c6806862ac58c713b9d0881638d4b5e86d1c5313cb9a',
     armv7l: 'fdbef63075c2a10f8bb3c6806862ac58c713b9d0881638d4b5e86d1c5313cb9a',
       i686: '3d8a715b9abf254ad6d63f0d2281313986ae97c3d1b8d08712083a6a2ed8db96',
     x86_64: 'd883974be648a61bc2eede02d41b44d1c647ee8e693521e7a3c9893738318e79'
  })

  depends_on 'python3'
  depends_on 'python3' => :logical

  no_source_build
end
