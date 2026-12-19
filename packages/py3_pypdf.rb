require 'buildsystems/pip'

class Py3_pypdf < Pip
  description 'A pure-python PDF library capable of splitting, merging, cropping, and transforming the pages of PDF files.'
  homepage 'https://github.com/py-pdf/pypdf'
  version "7.4.2-#{CREW_PY_VER}"
  license 'BSD-3-Clause'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '42dabacb806530f367c6f8dd04176b1cb41ccb5f31804c2dc32fc2d2fbc0e9a2',
     armv7l: '42dabacb806530f367c6f8dd04176b1cb41ccb5f31804c2dc32fc2d2fbc0e9a2',
       i686: 'a62070fa5e774b16cab7692af6548a3d23543924f94ef9e1594bced54bab7533',
     x86_64: 'e50a8c1c93a61e8beeaf1699c3d10d298baa205c6853f3a7d590fc8d95994f52'
  })

  depends_on 'python3'
  depends_on 'python3' => :logical

  no_source_build
end
