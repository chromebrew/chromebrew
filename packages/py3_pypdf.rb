require 'buildsystems/pip'

class Py3_pypdf < Pip
  description 'A pure-python PDF library capable of splitting, merging, cropping, and transforming the pages of PDF files.'
  homepage 'https://github.com/py-pdf/pypdf'
  version "7.3.0-#{CREW_PY_VER}"
  license 'BSD-3-Clause'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '6e410eb380ec5cc94ba7a28b1d6e58a1e1178bb12fa1d2fc9790f8278f2147c2',
     armv7l: '6e410eb380ec5cc94ba7a28b1d6e58a1e1178bb12fa1d2fc9790f8278f2147c2',
       i686: '436907f4bd80d2b713979ee9ef4b234e35405eef5a5a98ee561c301f9b87b967',
     x86_64: '113917814cc69184dbf7b148ab55b966a8169bb0700eacaee3c1dd67477c26aa'
  })

  depends_on 'python3'
  depends_on 'python3' => :logical

  no_source_build
end
