require 'buildsystems/pip'

class Py3_platformdirs < Pip
  description 'A small Python package for determining appropriate platform-specific dirs.'
  homepage 'https://pypi.org/project/platformdirs'
  version "4.14.10-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'da4edaf6c585ccfa0e1b5255b5b99bea16e662679ded1a75fc57a3ec49c86766',
     armv7l: 'da4edaf6c585ccfa0e1b5255b5b99bea16e662679ded1a75fc57a3ec49c86766',
       i686: '8c13ec64af8ad5aaccdce55b159a4941eac71f07abc21952bfed11eea5745b2c',
     x86_64: '86730a001ef5739017d28021090f7116d92cb3fa484417f6c902a6f5cbfa87e0'
  })

  depends_on 'python3' => :logical

  no_source_build
end
