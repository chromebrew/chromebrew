require 'buildsystems/pip'

class Py3_botocore < Pip
  description 'Low-level, data-driven core of boto 3.'
  homepage 'https://github.com/boto/botocore'
  version "1.45.7-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '84c10f90e2aaf63418bfd9d39acd39ecd9a535fa63f87f3f2fbc59d4a28c0410',
     armv7l: '84c10f90e2aaf63418bfd9d39acd39ecd9a535fa63f87f3f2fbc59d4a28c0410',
       i686: '122770f990a5ffebf7f88bc6d18a5dee0fe6e39d7181aaba9e8e595da75dd209',
     x86_64: '8dbc269de963c8ba30749ee25212c6ece473e466fa332d5ff3490f0255012718'
  })

  depends_on 'python3' => :logical

  no_source_build
end
