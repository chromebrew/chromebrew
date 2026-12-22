require 'buildsystems/pip'

class Py3_botocore < Pip
  description 'Low-level, data-driven core of boto 3.'
  homepage 'https://github.com/boto/botocore'
  version "1.45.6-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '7d8356e7f8a20653dd8059ae88e80ea03598043f9eadbc905c98a1fb99bfd449',
     armv7l: '7d8356e7f8a20653dd8059ae88e80ea03598043f9eadbc905c98a1fb99bfd449',
       i686: 'bace523a83ee1d5828579008ca7cdcd124c0408f7e3e33f589b2da2243121244',
     x86_64: 'e05dac758b5c7ec944135be8d585b57ce860e549571b1243c90401c84eaf5790'
  })

  depends_on 'python3' => :logical

  no_source_build
end
