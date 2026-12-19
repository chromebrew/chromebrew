require 'buildsystems/pip'

class Py3_xlsxwriter < Pip
  description 'XlsxWriter is a Python module for creating Excel XLSX files.'
  homepage 'https://xlsxwriter.readthedocs.io/'
  version "3.3.7-#{CREW_PY_VER}"
  license 'BSD'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '4dd5b1b4428bd7cc6d613aa926a7fa8703b30ec1cc5c74c2b2b5450658c0a4a7',
     armv7l: '4dd5b1b4428bd7cc6d613aa926a7fa8703b30ec1cc5c74c2b2b5450658c0a4a7',
       i686: '46a359576de6acd2780b8fd8150333514fc8d4665721133965fffdb7fbc92bd8',
     x86_64: 'a8c5b8dc0e03f18f37afacdd4228e9162b5a55c87f1992d6c6d681f38621db1c'
  })

  depends_on 'python3' => :logical

  no_source_build
end
