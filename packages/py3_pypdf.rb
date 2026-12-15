require 'buildsystems/pip'

class Py3_pypdf < Pip
  description 'A pure-python PDF library capable of splitting, merging, cropping, and transforming the pages of PDF files.'
  homepage 'https://github.com/py-pdf/pypdf'
  version "7.4.0-#{CREW_PY_VER}"
  license 'BSD-3-Clause'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '2cf385452e19291c2249197215f31089ec3149b4255b604de17c14641924ad9b',
     armv7l: '2cf385452e19291c2249197215f31089ec3149b4255b604de17c14641924ad9b',
       i686: 'ec493e5ec40f3604b1134a7f9a3fce950f92db0ea15319b9908bbdf90d32646a',
     x86_64: 'aaabf94bf57573503bd90f20e31ad06731a5d9e7839f1db1a604c6bfe461f306'
  })

  depends_on 'python3'
  depends_on 'python3' => :logical

  no_source_build
end
