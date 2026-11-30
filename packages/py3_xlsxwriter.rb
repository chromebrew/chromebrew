require 'buildsystems/pip'

class Py3_xlsxwriter < Pip
  description 'XlsxWriter is a Python module for creating Excel XLSX files.'
  homepage 'https://xlsxwriter.readthedocs.io/'
  version "3.3.5-#{CREW_PY_VER}"
  license 'BSD'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '9a9e0b56c554736b7a91ec4a886b84f5a4df04ff647880bc37fc1d41aed6f9ce',
     armv7l: '9a9e0b56c554736b7a91ec4a886b84f5a4df04ff647880bc37fc1d41aed6f9ce',
       i686: '3f56d499e7b25c90a67371141fd89cf14e4e4d8bb1e5f179a0579e5e4ba6961e',
     x86_64: 'be68d27feea30d4d911095c09da31f6c198f4002b4c4b3d28e7082c2fb1ed591'
  })

  depends_on 'python3' => :logical

  no_source_build
end
